package worldboat.command
{
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import worldboat.proxy.WorldBoatStrengthenProxy;
   
   public class WorldBoatStrengthenCommand extends SimpleCommand
   {
      
      public function WorldBoatStrengthenCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:Object = null;
         var _loc4_:Boolean = false;
         var _loc2_:WorldBoatStrengthenProxy = facade.retrieveProxy(WorldBoatStrengthenProxy.NAME) as WorldBoatStrengthenProxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_STRENGTHEN_WORLDBOAT:
               _loc3_ = param1.getBody();
               _loc4_ = Boolean(_loc3_.Open);
               if(_loc4_)
               {
                  _loc2_.strBoatOpen(int(_loc3_.type),int(_loc3_.sType),int(_loc3_.belGol),_loc3_.Open,_loc3_.num);
               }
               else
               {
                  _loc2_.strBoat(int(_loc3_.type),int(_loc3_.sType),int(_loc3_.belGol),_loc3_.Open,_loc3_.num);
               }
               break;
            case NoticeConst.CS_GET_WORLDBOAT_INFO:
               _loc2_.getInfo();
               break;
            case NoticeConst.WORLD_BOAT_FACEID_CHANGE:
               _loc2_.refreshBoat(int(param1.getBody()));
               break;
            case NoticeConst.CS_GETNEPINFO:
               _loc2_.getNepInfo();
               break;
            case NoticeConst.CS_STRENGTHNEP:
               _loc2_.strengthNep(param1.getBody().$attrtype,param1.getBody().$strType,param1.getBody().num);
               break;
            case NoticeConst.CS_SETNEPID:
               _loc2_.switchNepId(int(param1.getBody()));
               break;
            case NoticeConst.CS_BUY_CROSSSERVER_PET_FREE:
               _loc2_.buyPetFree(int(param1.getBody()));
         }
      }
   }
}

