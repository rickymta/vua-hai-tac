package game.modules.elementLevelUp.mediator
{
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.modules.elementLevelUp.command.ElementLevelUpCommand;
   import game.modules.elementLevelUp.proxy.ElementLevelUpProxy;
   import game.modules.elementLevelUp.view.ElementLevelUpWin;
   import game.modules.user.mediator.HeroesInfoMediator;
   import game.mvc.NoticeConst;
   import game.xmlParsers.elementLevelUp.ElementLevelUpManager;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class ElementLevelUpMediator extends PirateMediator
   {
      
      public static const NAME:String = "game.modules.elementLevelUp.mediator.ElementLevelUpMediator";
      
      private var _win:ElementLevelUpWin;
      
      public function ElementLevelUpMediator(param1:Object = null)
      {
         super(NAME,param1);
         this._win = param1 as ElementLevelUpWin;
         this._win.showHander = this.showHandler;
         this._win.buyHandler = this.onBuyExpHandler;
      }
      
      private function showHandler(param1:Object) : void
      {
         this._win.heropanel.setData(MainData.getInstance().groupData.list);
         this.checkData();
      }
      
      private function checkData(param1:Object = null) : void
      {
         this.checkDataAvialable(this.onDataComplete);
      }
      
      private function onDataComplete() : void
      {
         this._win.setData();
         sendNotification(NoticeConst.CS_BUY_ELEMENT_NUMS);
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().bagData,MainData.getInstance().groupData];
      }
      
      private function onBuyExpHandler(param1:int) : void
      {
         var _loc2_:int = MainData.getInstance().userData.gold_num;
         var _loc3_:int = int(ElementLevelUpManager.getBuyExpInfo(param1)[4]);
         var _loc4_:int = int(ElementLevelUpManager.getBuyExpInfo(param1)[3]);
         var _loc5_:Number = MainData.getInstance().userData.belly_num;
         var _loc6_:ElementLevelUpProxy = facade.retrieveProxy(ElementLevelUpProxy.NAME) as ElementLevelUpProxy;
         if(_loc6_.getNumsByType(param1) <= 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("arena.56"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(param1 == 1)
         {
            if(_loc5_ < _loc3_)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("bag.52"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            sendNotification(NoticeConst.CS_BUY_ELEMENT_EXP,{
               "gradeId":param1,
               "needGold":_loc3_,
               "getExp":_loc4_
            });
         }
         else
         {
            if(_loc2_ < _loc3_)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("user.29"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            sendNotification(NoticeConst.CS_BUY_ELEMENT_EXP,{
               "gradeId":param1,
               "needGold":_loc3_,
               "getExp":_loc4_
            });
         }
      }
      
      override public function onRegister() : void
      {
         if(!facade.hasProxy(ElementLevelUpProxy.NAME))
         {
            facade.registerProxy(new ElementLevelUpProxy());
         }
         facade.registerCommand(NoticeConst.CS_ELEMENT_FUSE_ALL,ElementLevelUpCommand);
         facade.registerCommand(NoticeConst.CS_ELEMENT_FUSE,ElementLevelUpCommand);
         facade.registerCommand(NoticeConst.CS_ELEMENT_AUTO_POUR,ElementLevelUpCommand);
         facade.registerCommand(NoticeConst.CS_BUY_ELEMENT_EXP,ElementLevelUpCommand);
         facade.registerCommand(NoticeConst.CS_BUY_ELEMENT_NUMS,ElementLevelUpCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy(ElementLevelUpProxy.NAME);
         facade.removeCommand(NoticeConst.CS_ELEMENT_FUSE_ALL);
         facade.removeCommand(NoticeConst.CS_ELEMENT_FUSE);
         facade.removeCommand(NoticeConst.CS_ELEMENT_AUTO_POUR);
         facade.removeCommand(NoticeConst.CS_BUY_ELEMENT_EXP);
         facade.removeCommand(NoticeConst.CS_BUY_ELEMENT_NUMS);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:ElementLevelUpProxy = facade.retrieveProxy(ElementLevelUpProxy.NAME) as ElementLevelUpProxy;
         var _loc3_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.SC_ELEMENT_FUSE:
            case NoticeConst.SC_ELEMENT_FUSE_ALL:
               this._win.playGemMovie(_loc3_ as Array);
               break;
            case NoticeConst.SC_ELEMENT_BAG_UPDATE_FUSE:
               this._win.updateBag(Boolean(_loc3_));
               break;
            case HeroesInfoMediator.REFRESH_HERO_PREPERTY:
               this._win.updateBag();
               break;
            case NoticeConst.SC_ELEMENT_AUTO_POUR:
               this._win.updatePour(_loc2_.elementExp,true);
               break;
            case NoticeConst.SC_BUY_ELEMENT_EXP:
               this._win.buyExpWin.updateExp(_loc2_.elementExp);
               this._win.updatePour(_loc2_.elementExp,false);
               break;
            case NoticeConst.SC_BUY_ELEMENT_NUMS:
               this._win.setPourBtn(true,_loc2_.elementExp);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_ELEMENT_FUSE_ALL,NoticeConst.SC_ELEMENT_FUSE,NoticeConst.SC_ELEMENT_BAG_UPDATE_FUSE,HeroesInfoMediator.REFRESH_HERO_PREPERTY,NoticeConst.SC_ELEMENT_AUTO_POUR,NoticeConst.SC_BUY_ELEMENT_EXP,NoticeConst.SC_BUY_ELEMENT_NUMS];
      }
   }
}

