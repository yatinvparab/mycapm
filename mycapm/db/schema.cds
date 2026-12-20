namespace con.training.capm;

using {con1.training.capm as common} from './commons';
using {
    cuid,
    managed,
    Country,
    Currency
} from '@sap/cds/common';


context coreBusiness {

    entity Customer {
        key NODE_KEY                 : common.Guid;
            customer_type            : String(2);
            email_address            : String(25);
            phone_number             : String(20);
            alternative_phone_number : String(20);
            website_url              : String(255);
            customer_name            : String(255);
            customer_id              : String(10);
            SITE_GUID                : Association to one ServiceSite;
            spareParts               : Association to many SparePart
                                           on spareParts.customer = $self;
    }

    entity ServiceSite {
        key NODE_KEY    : common.Guid;
            city        : String(255);
            postal_code : String(20);
            street      : String(255);
            building    : String(255);
            country     : String(255);
            site_type   : String(44);
            active_from : Date;
            active_to   : Date;
            latitude    : Decimal(9, 6);
            longitude   : Decimal(9, 6);
            customers   : Association to many Customer
                              on customers.SITE_GUID = $self;

    }

    entity Technician : cuid, managed {
        nameFirst     : String(255);
        nameLast      : String(255);
        email         : String(255);
        phone         : String(20);
        gender        : String(1) enum {
            Male = 'M';
            Female = 'F';
            Other = 'O'
        };
        language      : String(5);
        country       : Country;
        currency      : Currency;
        amount        : Decimal(15, 2) @(Semantics.amount.currencyCode: 'currency_code');
        accountNumber : String(15);
        bankId        : String(40);
        bankName      : String(255);
        Tickets       : Association to many Operations.serviceTicket
                            on Tickets.technician = $self;
    }


    @assert.unique: {partNumber: [part_number]}
    entity SparePart {
        key NODE_KEY       : common.Guid;
            part_number    : String(255);
            description    : localized String(255);
            price          : Decimal(15, 2) @(Semantics.amount.currencyCode: 'currency_code');
            category       : String(255);
            customer       : Association to one Customer;
            tax_class_code : Integer;
            measure_unit   : String(3);
            weight_measure : Decimal(15, 2);
            weight_unit    : String(3);
            currency_code  : String(4);
            width          : Decimal(15, 3);
            depth          : Decimal(15, 3);
            dim_unit       : String(3);
    }

    entity PriorityCode {
        key code        : String(2);
            description : String(255);
    }


}


context Operations {

    entity serviceTicket : common.Amount, cuid {
        ticket_number   : String(255);
        customer_guid   : Association to one coreBusiness.Customer;
        priority_status : Association to one coreBusiness.PriorityCode;
        technician      : Association to one coreBusiness.Technician;
        overall_status  : String(255);
        note            : String(1000);
        reported_date   : Date;
        reported_time   : Time;
        closed_date     : Date;
        closed_time     : Time;

        Items           : Composition of many serviceTicketItem
                              on Items.parent = $self;
    }

    entity serviceTicketItem : common.Amount, cuid {
        parent      : Association to one serviceTicket;
        item_number : String(255);
        description : String(255);
        spare_part  : Association to one coreBusiness.SparePart;
    }
}
