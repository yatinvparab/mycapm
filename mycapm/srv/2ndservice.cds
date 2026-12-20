using { con.training.capm.coreBusiness as data} from '../db/schema';
using { con.training.capm.Operations as operations} from '../db/schema';


service secondService{
    
entity Technician as projection on data.Technician;
entity serviceTicket as projection on operations.serviceTicket;
entity ser

}