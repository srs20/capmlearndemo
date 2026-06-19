using {demo} from '../db/schema';

service ProjectService {
  entity Users as projection on demo.Users;
  entity Projects as projection on demo.Projects;
}