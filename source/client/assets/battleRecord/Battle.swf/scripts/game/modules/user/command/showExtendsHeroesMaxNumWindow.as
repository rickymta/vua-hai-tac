package game.modules.user.command
{
   import game.Environment;
   import game.data.MainData;
   import game.data.closeNoticeData.CloseNoticeFuncNode;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import util.Globalization;
   
   public final class showExtendsHeroesMaxNumWindow extends SimpleCommand
   {
      
      public function showExtendsHeroesMaxNumWindow()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var openHeroAt:uint = 0;
         var addClick:Function = null;
         var notification:INotification = param1;
         addClick = function():void
         {
            if(MainData.getInstance().userData.gold_num >= Environment.OPEN_RECRUIT_HERO_PRICE * (openHeroAt + 1))
            {
               MainData.getInstance().groupData.openHeroSlotAt(openHeroAt);
            }
            else
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("hero.95"),
                  "textFormat":TextFormatLib.red_12px
               });
            }
         };
         openHeroAt = MainData.getInstance().groupData.getNextHeroSlotIndex();
         var need:int = Environment.OPEN_RECRUIT_HERO_PRICE * (openHeroAt + 1);
         if(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.Node_OpenSlot_Hero))
         {
            addClick();
            return;
         }
         PopUpCenter.confirmWin(Globalization.getString("hero.92") + need + Globalization.getString("hero.93") + "\n" + Globalization.getString("hero.94"),addClick,null,0,true);
      }
   }
}

