package game.modules.pirateArena.view
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.closeNoticeData.CloseNoticeFuncNode;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.pirateArena.PirateArenaManager;
   import game.modules.pirateArena.proxy.PirateArenaProxy;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.progressBar.ProgressBar;
   import mmo.ui.control.window.ConfirmSwitchShowWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class InspireUI extends UISprite
   {
      
      private var _bg:UISprite;
      
      private var _title:UISkin;
      
      private var _gjTxt:Label;
      
      private var _fyTxt:Label;
      
      private var _smTxt:Label;
      
      private var _txtBg:UISkin;
      
      private var _goldBg:UISkin;
      
      private var _goldTxt:Label;
      
      private var _proBar:ProgressBar;
      
      public function InspireUI()
      {
         super();
         this.initUI();
      }
      
      private function initUI() : void
      {
         this._bg = new UISprite();
         this._bg.graphics.beginFill(0,0.5);
         this._bg.graphics.drawRect(0,0,120,103);
         this._bg.graphics.endFill();
         this._bg.x = 0;
         this._bg.y = 90;
         this.addChild(this._bg);
         this._title = UIManager.getUISkin("title");
         this.addChild(this._title);
         this._gjTxt = new Label(Globalization.getString("arenas.16") + "     0%",TextFormatLib.format_0xFF0000_12px_s);
         this._gjTxt.x = this._title.x;
         this._gjTxt.y = this._title.y + this._title.height + 60;
         this.addChild(this._gjTxt);
         this._fyTxt = new Label(Globalization.getString("arenas.17") + "     0%",TextFormatLib.format_0x00baff_12px);
         this._fyTxt.x = this._title.x;
         this._fyTxt.y = this._gjTxt.y + this._gjTxt.textHeight + 10;
         this.addChild(this._fyTxt);
         this._smTxt = new Label(Globalization.getString("arenas.18") + "     0%",TextFormatLib.format_0x00FF00_12px_s);
         this._smTxt.x = this._title.x;
         this._smTxt.y = this._fyTxt.y + this._fyTxt.textHeight + 10;
         this.addChild(this._smTxt);
         var _loc1_:ImgButton = new ImgButton(UIManager.getMultiUISkin("btnGoldInspire"));
         _loc1_.x = this._smTxt.x;
         _loc1_.y = this._smTxt.y + this._smTxt.textHeight + 15;
         _loc1_.addEventListener(MouseEvent.CLICK,this.onClick);
         _loc1_.setToolTip(Globalization.getString("arenas.28"));
         this.addChild(_loc1_);
         this._txtBg = UIManager.getUISkin("train_bg");
         this._txtBg.height = 22;
         this._txtBg.x = _loc1_.x + _loc1_.width - 4;
         this._txtBg.y = _loc1_.y + (_loc1_.height - this._txtBg.height) / 2;
         this.addChild(this._txtBg);
         this._goldBg = UIManager.getUISkin("gold");
         this._goldBg.x = this._txtBg.x + 5;
         this._goldBg.y = this._txtBg.y + 3;
         this.addChild(this._goldBg);
         this._goldTxt = new Label(XmlManager.arena.elements().@encourageNeedGold,TextFormatLib.format_0xFFFF00_12px_s);
         this._goldTxt.x = this._goldBg.x + 18;
         this._goldTxt.y = this._goldBg.y;
         this.addChild(this._goldTxt);
         this._txtBg.width = 25 + 10 * this._goldTxt.length;
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var clickCheckHandler:Function;
         var okFun:Function;
         var needgold:int = 0;
         var proxy:PirateArenaProxy = null;
         var win:ConfirmSwitchShowWindow = null;
         var e:MouseEvent = param1;
         var max:int = int(XmlManager.arena.elements().@encourageMaxLevel);
         needgold = int(XmlManager.arena.elements().@encourageNeedGold);
         if(PirateArenaManager._InspireLevel < max)
         {
            proxy = AppFacade.instance.retrieveProxy(PirateArenaProxy.NAME) as PirateArenaProxy;
            if(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.NODE_GW_PIRATEARENA_CD))
            {
               if(MainData.getInstance().userData.gold_num >= needgold)
               {
                  proxy.Inspire();
               }
               else
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("Gl.117"),
                     "textFormat":TextFormatLib.format_0xFF0000_12px_s
                  });
               }
            }
            else
            {
               clickCheckHandler = function(param1:Event = null):void
               {
                  var _loc2_:Array = MainData.getInstance().closeGoldNoticeData.setCloseGoldNotic(CloseNoticeFuncNode.NODE_GW_PIRATEARENA_CD,win.cbAlertAgain.isCheck);
                  AppFacade.instance.sendNotification(NoticeConst.CS_SET_COSTNOTICE,_loc2_);
               };
               okFun = function():void
               {
                  if(MainData.getInstance().userData.gold_num >= needgold)
                  {
                     proxy.Inspire();
                  }
                  else
                  {
                     AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("Gl.117"),
                        "textFormat":TextFormatLib.format_0xFF0000_12px_s
                     });
                  }
               };
               win = PopUpCenter.getWinByName(this.name + "confirmSwitchShowWindowInspireUI") as ConfirmSwitchShowWindow;
               win && (win.cbAlertAgain.isCheck = false);
               win = PopUpCenter.confirmSwitchShowWin(this,"InspireUI",StringUtil.substitute(Globalization.getString("arenas.26"),needgold),okFun,clickCheckHandler,0,true);
               win.cbAlertAgain.addEventListener(MouseEvent.CLICK,clickCheckHandler);
            }
         }
         else
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("arenas.21"),
               "textFormat":TextFormatLib.format_0xFF0000_12px_s
            });
         }
      }
      
      public function returnInspire(param1:Object) : void
      {
         this._gjTxt.text = Globalization.getString("arenas.16") + "     " + int(param1.gj * 100) + "%";
         this._fyTxt.text = Globalization.getString("arenas.17") + "     " + int(param1.fy * 100) + "%";
         this._smTxt.text = Globalization.getString("arenas.18") + "     " + int(param1.sm * 100) + "%";
      }
      
      public function close() : void
      {
         this._title.dispose();
         this._txtBg.dispose();
         this._goldBg.dispose();
         this._bg.graphics.clear();
         this._bg.dispose();
      }
   }
}

