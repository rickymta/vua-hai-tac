package fire.view
{
   import fire.manager.FireworkManager;
   import fire.mediator.FireworksMediator;
   import fire.view.mc.FireworksUI;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class FireworkWindow extends PopUpWindow
   {
      
      public static const EXCHANGE_WIN_NAME:String = "fire.view.FireworkWindow";
      
      private var _fireworksUI:FireworksUI;
      
      public var exchangeDetailWin:FireworksExchangeDetailWin;
      
      private var _myFireworksPoint:int;
      
      public function FireworkWindow()
      {
         super(622,450);
         this.setTitleImageData(UIManager.getUISkin("fireworksTitle").bitmapData,-20);
         this.initUI();
         AppFacade.instance.registerMediator(new FireworksMediator(this));
      }
      
      private function initUI() : void
      {
         FireworkManager.setFireworkInfo();
         this._fireworksUI = new FireworksUI();
         this._fireworksUI.x = 6;
         pane.addChild(this._fireworksUI);
         this._fireworksUI.fireExchangeBtn.addEventListener(MouseEvent.CLICK,this.onExchangeHandler);
         this.exchangeDetailWin = new FireworksExchangeDetailWin();
      }
      
      private function onExchangeHandler(param1:MouseEvent) : void
      {
         var _loc2_:Number = Number(MainData.getInstance().userData.gold_num);
         if(PopUpCenter.containsWin(EXCHANGE_WIN_NAME))
         {
            PopUpCenter.removePopUp(EXCHANGE_WIN_NAME);
         }
         else
         {
            if(this._fireworksUI.exchangeTempId == 0)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("horseFireworks.10"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            PopUpCenter.addPopUp(EXCHANGE_WIN_NAME,this.exchangeDetailWin,true,true);
            this.exchangeDetailWin.setExchangeData(this._fireworksUI.exchangeId,this._fireworksUI.exchangeTempId,this._myFireworksPoint);
         }
      }
      
      public function updateTickets(param1:int) : void
      {
         this._myFireworksPoint = FireworkManager.getFireworksTickets();
         this._fireworksUI.fireNumLabel.text = String(this._myFireworksPoint);
         this._fireworksUI.exchangeNumLabel.text = String(param1);
         if(PopUpCenter.containsWin(EXCHANGE_WIN_NAME))
         {
            PopUpCenter.removePopUp(EXCHANGE_WIN_NAME);
         }
      }
      
      override public function close() : void
      {
         this.exchangeDetailWin.isLive = false;
         this.exchangeDetailWin.close();
         if(PopUpCenter.containsWin(FireworksDropWin.NAME))
         {
            PopUpCenter.removePopUp(FireworksDropWin.NAME);
         }
         super.close();
      }
      
      override public function dispose() : void
      {
         FireworkManager.setExchangeInfo();
         super.dispose();
         AppFacade.instance.removeMediator(FireworksMediator.NAME);
      }
   }
}

