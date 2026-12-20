using {con.training.capm.coreBusiness as data} from '../db/schema';
using {con.training.capm.Operations as operations} from '../db/schema';
using {con.training.sap.views.views as views} from '../db/view';


service secondService {

    entity Technician                      as projection on data.Technician;
    entity serviceTicket                   as projection on operations.serviceTicket;
    @cds.redirection.target
    entity serviceTicketItem               as projection on operations.serviceTicketItem;

    @cds.redirection.target
    entity SparePart                       as projection on data.SparePart;
    @readonly entity PriorityCode          as projection on data.PriorityCode;

    // Read-only views
    @readonly entity CustomerView                    as projection on views.CustomerView;
    @readonly entity ticketItemView                  as projection on views.ticketItemView;
    @readonly entity SparePartView                   as projection on views.SparePartView;
    @readonly entity sparePartConsumptionView        as projection on views.sparePartConsumptionView;
    @readonly entity popularSparePartConsumptionView as projection on views.popularSparePartConsumptionView;

}
