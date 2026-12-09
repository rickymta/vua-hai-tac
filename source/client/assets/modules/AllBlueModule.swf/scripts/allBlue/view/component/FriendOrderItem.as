package allBlue.view.component
{
   import allBlue.dataManager.AllBlueManager;
   import allBlue.dataVo.OrderData;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.items.ItemManager;
   import game.items.framework.templates.Template_Fish;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.infoMC.IconInfoMC;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.toolTip.ToolTip;
   import mmo.utils.CountTimer;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class FriendOrderItem extends UISprite
   {
      
      private var _orderId:int;
      
      private var _friendId:int;
      
      private var _fishIconBg:UISkin;
      
      public var fishIcon:Icon;
      
      private var _statusLabel:Label;
      
      private var _infoLabel:Label;
      
      private var _protectedMc:MovieClip;
      
      public var stealBtn:ImgButton;
      
      public var willBtn:ImgButton;
      
      public var matureTimer:CountTimer;
      
      private var _toolTip:ToolTip;
      
      public function FriendOrderItem()
      {
         super();
         this._fishIconBg = UIManager.getUISkin("fishBg");
         this._fishIconBg.y = 6;
         this.addChild(this._fishIconBg);
         this.fishIcon = new Icon();
         this.fishIcon.y = 6;
         this.addChild(this.fishIcon);
         this.fishIcon.buttonMode = true;
         var _loc1_:UISkin = UIManager.getUISkin("text_bg3");
         _loc1_.width = 124;
         _loc1_.x = 48;
         this.addChild(_loc1_);
         this._statusLabel = new Label("",TextFormatLib.format_0x22ff56_14px);
         this._statusLabel.x = 45;
         this._statusLabel.y = -1;
         this._statusLabel.width = 122;
         this._statusLabel.autoSize = "center";
         this.addChild(this._statusLabel);
         this._infoLabel = new Label("",TextFormatLib.format_0x22ffae_12px);
         this._infoLabel.x = 52;
         this._infoLabel.y = 22;
         this._infoLabel.width = 130;
         this._infoLabel.autoSize = "center";
         this.addChild(this._infoLabel);
         this._protectedMc = AssetManager.getMc("ProtectedFish");
         this._protectedMc.x = 146;
         this._protectedMc.y = -4;
         this._protectedMc.buttonMode = true;
         this._protectedMc.addEventListener(MouseEvent.ROLL_OVER,this.rollOver);
         this._protectedMc.addEventListener(MouseEvent.ROLL_OUT,this.rollOut);
         this.stealBtn = new ImgButton(UIManager.getMultiUISkin("stealFishBtn"));
         this.stealBtn.x = 105;
         this.stealBtn.y = 40;
         this.addChild(this.stealBtn);
         this.stealBtn.setToolTip(Globalization.getString("allBlueFish.45"),UISprite.RIGHT_BOTTOM);
         this.willBtn = new ImgButton(UIManager.getMultiUISkin("willFishBtn"));
         this.willBtn.x = 140;
         this.willBtn.y = 40;
         this.addChild(this.willBtn);
         this.willBtn.setToolTip(Globalization.getString("allBlueFish.46"),UISprite.RIGHT_BOTTOM);
         this.matureTimer = new CountTimer();
         this.matureTimer.addEventListener(CountTimer.EVENT_TIMER,this.onCountTimerHandler);
         this.matureTimer.addEventListener(CountTimer.EVENT_TIMERCOMPLETE,this.onTimerCompleteHandler);
         this._toolTip = new ToolTip(Globalization.getString("allBlueFish.47"));
      }
      
      private function rollOver(param1:MouseEvent) : void
      {
         var _loc2_:Point = this._protectedMc.localToGlobal(new Point(this._protectedMc.width,this._protectedMc.height));
         this._toolTip.x = _loc2_.x;
         this._toolTip.y = _loc2_.y;
         Core.mainView.addChild(this._toolTip);
      }
      
      private function rollOut(param1:MouseEvent) : void
      {
         this._toolTip.parent && this._toolTip.parent.removeChild(this._toolTip);
      }
      
      private function onCountTimerHandler(param1:Event) : void
      {
         this._statusLabel.text = this.matureTimer.nextTimeFormat;
      }
      
      private function onTimerCompleteHandler(param1:Event) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CS_ENTER_FRIEND_FISH,this._friendId);
      }
      
      public function setOrderData(param1:OrderData, param2:Boolean) : void
      {
         var iconUrl:String = null;
         var fishTemp:Template_Fish = null;
         var onRollHandler:Function = null;
         var now:int = 0;
         var orderData:OrderData = param1;
         var isSubord:Boolean = param2;
         onRollHandler = function(param1:MouseEvent):void
         {
            var _loc2_:Point = null;
            switch(param1.type)
            {
               case MouseEvent.ROLL_OVER:
                  IconInfoMC.setContent(fishTemp);
                  _loc2_ = fishIcon.localToGlobal(new Point(48,0));
                  IconInfoMC.show(_loc2_,0);
                  break;
               case MouseEvent.ROLL_OUT:
                  IconInfoMC.hide();
            }
         };
         if(orderData == null)
         {
            return;
         }
         if(orderData.status == 0 || orderData.isOpen == false)
         {
            this.fishIcon.clear();
            this._statusLabel.defaultTextFormat = TextFormatLib.format_0xff4707_14px;
            this._statusLabel.text = Globalization.getString("allBlueFish.49");
            this._protectedMc.parent && this._protectedMc.parent.removeChild(this._protectedMc);
            this.willBtn.visible = false;
            this.stealBtn.visible = false;
            this._infoLabel.text = "";
            this.matureTimer.stop();
            return;
         }
         if(orderData.status == 1)
         {
            now = TimeManager.getInstance().getTime() / 1000;
            orderData.cdTime = orderData.endTime - now;
            this._statusLabel.defaultTextFormat = TextFormatLib.format_0x47e3ff_14px;
            if(orderData.cdTime <= 0)
            {
               this.dispatchEvent(new Event(CountTimer.EVENT_TIMERCOMPLETE));
               return;
            }
            this.matureTimer.start(orderData.cdTime);
            iconUrl = AllBlueManager.instance.getFishIconUrl(orderData.fishId,1);
            this.fishIcon.setData(UrlManager.getAllBlueIMG(iconUrl));
            if(orderData.surWishedTimes == 0)
            {
               this._infoLabel.defaultTextFormat = TextFormatLib.grey_12px;
               this._infoLabel.text = Globalization.getString("allBlueFish.50");
               this.willBtn.visible = false;
            }
            else
            {
               this._infoLabel.defaultTextFormat = TextFormatLib.format_0x22ffae_12px;
               this._infoLabel.text = StringUtil.substitute(Globalization.getString("allBlueFish.51"),orderData.surWishedTimes,orderData.wishTotalTimes);
               this.willBtn.visible = !orderData.isWilled;
            }
            if(orderData.surStealedTimes <= 0)
            {
               this.stealBtn.visible = false;
            }
            else
            {
               this.stealBtn.visible = isSubord;
               if(isSubord && Boolean(this.willBtn.visible))
               {
                  this.stealBtn.x = 105;
               }
               else
               {
                  this.stealBtn.x = 140;
               }
            }
         }
         else if(orderData.status == 2)
         {
            this.matureTimer.stop();
            this._statusLabel.defaultTextFormat = TextFormatLib.format_0x22ff56_14px;
            this._statusLabel.text = Globalization.getString("allBlueFish.36");
            this.willBtn.visible = false;
            iconUrl = AllBlueManager.instance.getFishIconUrl(orderData.fishId,1);
            this.fishIcon.setData(UrlManager.getAllBlueIMG(iconUrl));
            if(orderData.surStealedTimes <= 0)
            {
               this._infoLabel.defaultTextFormat = TextFormatLib.grey_12px;
               this._infoLabel.text = Globalization.getString("allBlueFish.52");
               this.stealBtn.visible = false;
            }
            else
            {
               this._infoLabel.defaultTextFormat = TextFormatLib.format_0x22ffae_12px;
               this._infoLabel.text = StringUtil.substitute(Globalization.getString("allBlueFish.53"),orderData.surStealedTimes,orderData.stealTotalTimes);
               this.stealBtn.visible = !orderData.isSteal;
               this.stealBtn.x = 140;
            }
         }
         if(orderData.isProtected)
         {
            this.addChild(this._protectedMc);
         }
         else
         {
            this._protectedMc.parent && this._protectedMc.parent.removeChild(this._protectedMc);
         }
         this.fishIcon.addEventListener(MouseEvent.ROLL_OVER,onRollHandler);
         this.fishIcon.addEventListener(MouseEvent.ROLL_OUT,onRollHandler);
         fishTemp = ItemManager.getInstance().getItemTemplate(String(orderData.fishId)) as Template_Fish;
      }
      
      public function get orderId() : int
      {
         return this._orderId;
      }
      
      public function set orderId(param1:int) : void
      {
         this._orderId = param1;
      }
      
      public function get friendId() : int
      {
         return this._friendId;
      }
      
      public function set friendId(param1:int) : void
      {
         this._friendId = param1;
      }
   }
}

