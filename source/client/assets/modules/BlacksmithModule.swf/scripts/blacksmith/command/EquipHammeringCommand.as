package blacksmith.command
{
   import blacksmith.proxy.EquipHammeringProxy;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class EquipHammeringCommand extends SimpleCommand
   {
      
      public function EquipHammeringCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.CS_MATERIAL_EXCHANGE:
               EquipHammeringProxy(facade.retrieveProxy(EquipHammeringProxy.NAME)).exchangeMaterial(_loc2_.exchange_id,_loc2_.num);
               break;
            case NoticeConst.CS_HAMMERING_EQUIP:
               EquipHammeringProxy(facade.retrieveProxy(EquipHammeringProxy.NAME)).forgeEquip(_loc2_.upID,_loc2_.equipID,_loc2_.isGold);
         }
      }
   }
}

