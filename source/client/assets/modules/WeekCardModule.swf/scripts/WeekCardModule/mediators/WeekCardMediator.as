package WeekCardModule.mediators
{
   import WeekCardModule.command.WeekCardCommand;
   import WeekCardModule.proxys.DataProxy;
   import WeekCardModule.proxys.WeekCardProxy;
   import WeekCardModule.proxys.vo.DataVO;
   import WeekCardModule.utils.GL;
   import WeekCardModule.views.WeekCardWin;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.closeNoticeData.CloseNoticeFuncNode;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.SwitchButton;
   import mmo.ui.control.window.ConfirmSwitchShowWindow;
   import mmo.ui.event.ButtonEvent;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class WeekCardMediator extends PirateMediator
   {
      
      public static const NAME:String = "WeekCardMediator";
      
      private var _weekCardWin:WeekCardWin;
      
      public function WeekCardMediator(param1:WeekCardWin = null)
      {
         super(NAME,param1);
         this._weekCardWin = param1;
         this._weekCardWin.showHander = this.showHandler;
         this._weekCardWin.closeHander = this.closeHandler;
         this._weekCardWin.clickHandler = this.clickHandler;
      }
      
      override public function onRegister() : void
      {
         AppFacade.instance.registerProxy(new WeekCardProxy(WeekCardProxy.NAME));
         AppFacade.instance.registerProxy(new DataProxy(DataProxy.NAME));
         facade.registerCommand(NoticeConst.CS_GET_WEEK_CARD_INFO,WeekCardCommand);
         facade.registerCommand(NoticeConst.CS_BUY_WEEK_CARD,WeekCardCommand);
         facade.registerCommand(NoticeConst.CS_GET_WEEK_CARD_REWARD,WeekCardCommand);
      }
      
      override public function onRemove() : void
      {
         AppFacade.instance.removeProxy(WeekCardProxy.NAME);
         AppFacade.instance.removeProxy(DataProxy.NAME);
         facade.removeCommand(NoticeConst.CS_GET_WEEK_CARD_INFO);
         facade.removeCommand(NoticeConst.CS_BUY_WEEK_CARD);
         facade.removeCommand(NoticeConst.CS_GET_WEEK_CARD_REWARD);
      }
      
      override protected function dataSource() : Array
      {
         return [];
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.INIT_WEEK_CARD_INFO,NoticeConst.SC_BUY_WEEK_CARD,NoticeConst.SC_GET_WEEK_CARD_INFO,NoticeConst.SC_GET_WEEK_CARD_REWARD];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:DataVO = null;
         switch(param1.getName())
         {
            case NoticeConst.INIT_WEEK_CARD_INFO:
               _loc2_ = param1.getBody() as DataVO;
               this._weekCardWin.initWeekCardInfoByConfig(_loc2_);
               sendNotification(NoticeConst.CS_GET_WEEK_CARD_INFO);
               break;
            case NoticeConst.SC_BUY_WEEK_CARD:
               this._weekCardWin.showWeekCardInfoByRet(param1.getBody());
               break;
            case NoticeConst.SC_GET_WEEK_CARD_INFO:
               this._weekCardWin.showWeekCardInfoByRet(param1.getBody());
               break;
            case NoticeConst.SC_GET_WEEK_CARD_REWARD:
               this._weekCardWin.updateWeekCardInfoAfterReward();
         }
      }
      
      private function showHandler(param1:Object = null) : void
      {
         sendNotification(NoticeConst.CS_GET_WEEK_CARD_INFO);
      }
      
      private function closeHandler(param1:Object = null) : void
      {
      }
      
      private function clickHandler(param1:MouseEvent) : void
      {
         var _confirmPOP:Function;
         var str:String = null;
         var cost:int = 0;
         var event:MouseEvent = param1;
         if(event.target == this._weekCardWin.rewardBtn)
         {
            if(this._weekCardWin.isBuyed)
            {
               if(this._weekCardWin.leftDays == 0)
               {
                  str = GL.REWARD_IS_OVER;
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":str,
                     "textFormat":TextFormatLib.format_verdana_0x00FF00_14px
                  });
                  return;
               }
               sendNotification(NoticeConst.CS_GET_WEEK_CARD_REWARD);
            }
            else
            {
               if(this._weekCardWin.leftDays == 0)
               {
                  str = GL.NOT_BUY;
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":str,
                     "textFormat":TextFormatLib.format_verdana_0x00FF00_14px
                  });
                  return;
               }
               sendNotification(NoticeConst.CS_GET_WEEK_CARD_REWARD);
            }
         }
         else if(event.target == this._weekCardWin.payBtn)
         {
            if(this._weekCardWin.payBtn.text == GL.BUY)
            {
               if(this._weekCardWin.price > MainData.getInstance().userData.gold_num)
               {
                  str = GL.NOT_ENOUGH_GOLD;
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":str,
                     "textFormat":TextFormatLib.format_verdana_0x00FF00_14px
                  });
                  return;
               }
               cost = this._weekCardWin.price;
               if(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.NODE_WEEK_CARD_TIPS))
               {
                  MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - this._weekCardWin.price;
                  sendNotification(NoticeConst.CS_BUY_WEEK_CARD);
               }
               else
               {
                  _confirmPOP = function(param1:String, param2:String, param3:int, param4:String = ""):void
                  {
                     var pop:ConfirmSwitchShowWindow = null;
                     var dt:Array = null;
                     var _check:Function = null;
                     var _confirmCallback:Function = null;
                     var popTXT:String = param1;
                     var note:String = param2;
                     var node:int = param3;
                     var onlyName:String = param4;
                     _check = function():void
                     {
                        dt = MainData.getInstance().closeGoldNoticeData.setCloseGoldNotic(node,(pop.cbAlertAgain as SwitchButton).isCheck);
                        sendNotification(NoticeConst.CS_SET_COSTNOTICE,dt);
                     };
                     _confirmCallback = function():void
                     {
                        MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _weekCardWin.price;
                        sendNotification(NoticeConst.CS_BUY_WEEK_CARD);
                     };
                     pop = PopUpCenter.confirmSwitchShowWin(getViewComponent() as UISprite,onlyName,popTXT + "\r\n",_confirmCallback,null,0,true);
                     (pop.cbAlertAgain as SwitchButton).addEventListener(ButtonEvent.Button_Update,_check);
                  };
                  _confirmPOP(StringUtil.substitute(Globalization.getString("weekCard.22"),cost),"",CloseNoticeFuncNode.NODE_WEEK_CARD_TIPS);
               }
            }
            else
            {
               AppFacade.instance.sendNotification(NoticeConst.CHARGEGOLD_QUEST);
            }
         }
      }
   }
}

