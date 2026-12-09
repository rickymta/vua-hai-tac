package elves.view
{
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.modules.elves.manager.ElvesManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class ElvesItem extends UISprite
   {
      
      private var icon:Icon;
      
      private var nameTF:Label;
      
      private var timeTF:Label;
      
      private var submitBtn:Button;
      
      private var _elves:XML;
      
      private var _lastTime:int;
      
      private var _timer:Timer;
      
      public var id:int;
      
      public var isOpen:Boolean;
      
      public var cost:int;
      
      public var discount:int;
      
      public function ElvesItem()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("bg_hero_normal");
         _loc1_.width = 218;
         _loc1_.height = 78;
         this.addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("slot_bg");
         _loc2_.x = 6;
         _loc2_.y = 14;
         addChild(_loc2_);
         this.icon = new Icon();
         this.icon.x = 6;
         this.icon.y = 14;
         this.addChild(this.icon);
         this.nameTF = new Label("",TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.nameTF.x = 64;
         this.nameTF.y = 19;
         this.addChild(this.nameTF);
         var _loc3_:UISkin = UIManager.getUISkin("line2");
         _loc3_.x = 55;
         _loc3_.y = 39;
         _loc3_.width = 150;
         this.addChild(_loc3_);
         this.timeTF = new Label("",TextFormatLib.format_0xFF0000_12px,[FilterLib.glow_0x272727]);
         this.timeTF.x = 64;
         this.timeTF.y = 45;
         this.addChild(this.timeTF);
         this.submitBtn = new Button("",null,60,UIManager.getMultiUISkin("btn_topMenu"));
         this.submitBtn.x = 148;
         this.submitBtn.setTextOffset(0,-2);
         this.submitBtn.y = 17;
         this.submitBtn.addEventListener(MouseEvent.CLICK,this.onMouseClickHandler);
         this.addChild(this.submitBtn);
         this._timer = new Timer(1000);
         this._timer.addEventListener(TimerEvent.TIMER,this.onTimerHandler);
      }
      
      private function onTimerHandler(param1:TimerEvent) : void
      {
         --this._lastTime;
         this.timeTF.htmlText = this.formatTime(this._lastTime);
      }
      
      public function setData(param1:XML) : void
      {
         this._elves = param1;
         this.icon.setData("bitmaps/elves/" + this._elves.@icon);
         this.icon.setToolTip(this._elves.@desc);
         this.nameTF.text = this._elves.@name;
         this.cost = this._elves.@price;
         this.discount = this._elves.@discount;
         var _loc2_:ElvesManager = ElvesManager.getInstance();
         this.id = this._elves.@id;
         switch(int(this._elves.@id))
         {
            case 1:
               if(this._elves.@level <= ElvesManager.getInstance().level)
               {
                  this.submitBtn.enabled = true;
                  this.isOpen = true;
               }
               else
               {
                  this.submitBtn.enabled = false;
                  this.isOpen = false;
               }
               this._lastTime = int(_loc2_.getOpenOrd() / 1000);
               break;
            case 2:
               if(this._elves.@level <= ElvesManager.getInstance().level)
               {
                  this.isOpen = true;
                  this.submitBtn.enabled = true;
               }
               else
               {
                  this.submitBtn.enabled = false;
                  this.isOpen = false;
               }
               this._lastTime = int(_loc2_.getOpenFish() / 1000);
               break;
            case 3:
               if(this._elves.@level <= ElvesManager.getInstance().level)
               {
                  this.isOpen = true;
                  this.submitBtn.enabled = true;
               }
               else
               {
                  this.submitBtn.enabled = false;
                  this.isOpen = false;
               }
               this._lastTime = int(_loc2_.getOpenTreasure() / 1000);
               break;
            case 4:
               if(this._elves.@level <= ElvesManager.getInstance().level)
               {
                  this.isOpen = true;
                  this.submitBtn.enabled = true;
               }
               else
               {
                  this.submitBtn.enabled = false;
                  this.isOpen = false;
               }
               this._lastTime = int(_loc2_.getOpenFace() / 1000);
         }
         this.timeTF.htmlText = this.formatTime(this._lastTime);
      }
      
      private function formatTime(param1:int) : String
      {
         if(param1 > 0)
         {
            this.submitBtn.text = Globalization.getString("elves.1");
            this._timer.start();
            return StringUtil.substitute(Globalization.getString("elves.2"),Math.floor(param1 / (60 * 60 * 24)),Math.floor(param1 / 60 / 60 % 24),Math.floor(param1 / 60 % 60),Math.floor(param1 % 60));
         }
         this._timer.stop();
         this.submitBtn.text = Globalization.getString("tavern.5");
         return StringUtil.substitute(Globalization.getString("elves.3"),this._elves.@price,this._elves.@day);
      }
      
      private function onMouseClickHandler(param1:MouseEvent) : void
      {
         var event:MouseEvent = param1;
         PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("elves.4"),this._elves.@price,this._elves.@name,this._elves.@day),function():void
         {
            if(MainData.getInstance().userData.gold_num >= int(_elves.@price))
            {
               AppFacade.instance.sendNotification(NoticeConst.ELVES_ICSTIME,[int(_elves.@id),_elves.@price]);
            }
            else
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("bag.53"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px,
                  "runTime":2
               });
            }
         },null,0,true);
      }
   }
}

