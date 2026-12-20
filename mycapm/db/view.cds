namespace con.training.sap.views;

using {con.training.capm.coreBusiness as data, con.training.capm.Operations as operations} from './schema';

context views {

    define view ![CustomerView] as
        select from data.Customer {
            key NODE_KEY          as ![CustomerKey], //This tell the frame work that the field NODE_KEY needs to be displayed as CustomerKey
                customer_type,
                email_address,
                phone_number,
                alternative_phone_number,
                website_url,
                customer_name,
                customer_id,
                SITE_GUID.country as ![Country],
        };

    define view ![SparePart] as
        select from data.SparePart {
                @EnduserText.label: [
                    {
                        language: 'en',
                        text    : 'Part Number'
                    },
                    {
                        language: 'de',
                        text    : 'Teilnummer'
                    },

                ]
            key part_number,
                @EnduserText.label: [
                    {
                        language: 'en',
                        text    : 'Description'
                    },
                    {
                        language: 'de',
                        text    : 'Beschreibung'
                    },

                ]
                description
        };

    define view ![ticketItemView] as
        select from operations.serviceTicketItem {
            key ID                                     as ![ItemID],
                parent.ticket_number                   as ![TicketNumber],
                parent.customer_guid.customer_id       as ![CustomerID],
                parent.technician.nameFirst            as ![TechnicianFirstName],
                parent.technician.nameLast             as ![TechnicianLastName],
                parent.technician.email                as ![TechnicianEmail],
                parent.technician.phone                as ![TechnicianPhone],
                parent.customer_guid.SITE_GUID.country as ![CustomerCountry],
                spare_part.part_number                 as ![PartNumber],
                spare_part.description                 as ![SparePartDescription]
        };

    // Define Lazy Loading keyword 'mixin'
    define view ![SparePartView] as
        select from data.SparePart
        mixin {
            TicketItems : Association to many ticketItemView
                              on TicketItems.PartNumber = $projection.PartNumber
        }
        into {
            key part_number as ![PartNumber],
                description as ![Description],
                price       as ![Price],
                TicketItems as ![TicketItems]

        };


    define view ![sparePartConsumptionView] as
        select from data.SparePart as part {
            key part.part_number as ![PartNumber],
                part.description as ![Description],
                part.price       as ![Price],
                (
                    select count( * ) from operations.serviceTicketItem as Items
                    where
                        Items.spare_part.part_number = part.part_number
                )                as ![ConsumptionCount] : Integer,
        };

    define view ![popularSparePartConsumptionView] as
        select from sparePartConsumptionView {
            key PartNumber,
                Description,
                Price,
                ConsumptionCount
        }
        where
            ConsumptionCount > 2;

}
