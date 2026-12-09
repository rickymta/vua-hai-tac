package game.modules.user.control
{
   import game.data.MainData;
   import game.items.ItemManager;
   import game.items.framework.items.DevilFruit;
   import game.modules.user.model.HeroEquipItemProxy;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import util.Globalization;
   
   public class DevilFruitCommand extends SimpleCommand
   {
      
      public function DevilFruitCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:Array = null;
         var _loc3_:HeroEquipItemProxy = null;
         var _loc4_:DevilFruit = null;
         switch(param1.getName())
         {
            case NoticeConst.HERO_ADD_DEVILFRUIT:
               _loc2_ = param1.getBody() as Array;
               if(!_loc2_ || _loc2_.length < 4)
               {
                  return;
               }
               _loc4_ = ItemManager.getInstance().getItemInstanceByID(_loc2_[1]) as DevilFruit;
               if(!_loc4_.canEquipBySlot(_loc2_[3]))
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("fruitInfo.8"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               if(MainData.getInstance().groupData.getHeroDataByHeroID(_loc2_[0]).devilFruits.hasThisTypeFruit(_loc4_))
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("fruitInfo.9"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               if(MainData.getInstance().groupData.getHeroDataByHeroID(_loc2_[0]).devilFruits.hasSamePropertyFruit(_loc4_))
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("hero.156"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               _loc3_ = facade.retrieveProxy(HeroEquipItemProxy.NAME) as HeroEquipItemProxy;
               _loc3_.sendEquipDevilFruitCommand(_loc2_[0],_loc2_[1],_loc2_[2],_loc2_[3]);
               break;
            case NoticeConst.HERO_REMOVE_DEVILFRUIT:
               _loc2_ = param1.getBody() as Array;
               if(Boolean(_loc2_) && _loc2_.length >= 2)
               {
                  _loc3_ = AppFacade.instance.retrieveProxy(HeroEquipItemProxy.NAME) as HeroEquipItemProxy;
                  _loc3_.sendRemoveDevilFruitCommand(_loc2_[0],_loc2_[1],_loc2_[2]);
               }
               break;
            case NoticeConst.CS_OPENDAIMONAPPLEBYITEM:
               _loc3_ = AppFacade.instance.retrieveProxy(HeroEquipItemProxy.NAME) as HeroEquipItemProxy;
               _loc3_.openDaimonAppleByItem(param1.getBody().hid,param1.getBody().position);
         }
      }
   }
}

