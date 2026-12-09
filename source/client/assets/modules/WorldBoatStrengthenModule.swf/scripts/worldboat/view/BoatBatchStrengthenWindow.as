package worldboat.view
{
   import flash.events.Event;
   import flash.events.FocusEvent;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFieldType;
   import flash.text.TextFormat;
   import flash.text.TextFormatAlign;
   import game.data.MainData;
   import game.data.ModuleData;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   import worldboat.mediator.WorldBoatStrengthenMediator;
   
   public class BoatBatchStrengthenWindow extends PopUpWindow
   {
      
      public static var _obj:Object;
      
      public static const NAME:String = "WorldBoatStrengthenModule.worldboat.view.BoatBatchStrengthenWindow";
      
      private var btnArr:Array = [];
      
      private var _input:TextField;
      
      private var _goldTip:Label;
      
      private var _gold:int;
      
      private var numArr:Array = [10,20,50,100];
      
      private var _callBack:Function;
      
      public function BoatBatchStrengthenWindow(param1:Function)
      {
         var _loc11_:Button = null;
         super(306,212);
         isLive = true;
         title = Globalization.getString("MonsterStrength.9");
         this._callBack = param1;
         var _loc2_:UISkin = addChild(UIManager.getUISkin("pane_bg_light")) as UISkin;
         _loc2_.x = 6;
         _loc2_.y = 30;
         _loc2_.setSize(292,136);
         var _loc3_:UISkin = addChild(UIManager.getUISkin("train_bg")) as UISkin;
         _loc3_.x = 16;
         _loc3_.y = 40;
         _loc3_.setSize(272,64);
         var _loc4_:int = 0;
         while(_loc4_ < this.numArr.length)
         {
            _loc11_ = new Button(String(this.numArr[_loc4_]),null,52,UIManager.getMultiUISkin("BatchStrengthen" + _loc4_));
            _loc11_.x = 30 + 62 * _loc4_;
            _loc11_.y = 46;
            _loc11_.name = this.numArr[_loc4_];
            _loc11_.addEventListener(MouseEvent.CLICK,this.selectClick);
            this.addChild(_loc11_);
            this.btnArr.push(_loc11_);
            _loc4_++;
         }
         var _loc5_:Label = addChild(new Label(Globalization.getString("MonsterStrength.10"),TextFormatLib.format_0xFFB932_14px)) as Label;
         var _loc6_:Label = addChild(new Label(Globalization.getString("DigTreasure.13"),TextFormatLib.format_0xFFB932_14px)) as Label;
         _loc5_.x = 60;
         _loc6_.x = 212;
         _loc5_.y = _loc6_.y = 110;
         var _loc7_:UISkin = addChild(UIManager.getUISkin("text_bg_11")) as UISkin;
         _loc7_.x = 128;
         _loc7_.y = 110;
         _loc7_.setSize(82,22);
         this._input = addChild(new TextField()) as TextField;
         this._input.x = 128;
         this._input.y = 111;
         this._input.width = 76;
         this._input.height = 18;
         this._input.type = TextFieldType.INPUT;
         this._input.restrict = "0-9";
         var _loc8_:TextFormat = new TextFormat("Verdana",14,16777215);
         _loc8_.align = TextFormatAlign.CENTER;
         this._input.defaultTextFormat = _loc8_;
         this._input.border = true;
         this._input.maxChars = 3;
         this._input.text = String(this.numArr[0]);
         this._input.addEventListener(Event.CHANGE,this.textInputHandler);
         this._input.addEventListener(FocusEvent.FOCUS_OUT,this._numfocusOutHandler);
         this._input.addEventListener(KeyboardEvent.KEY_DOWN,this.stopEvent);
         this._input.addEventListener(KeyboardEvent.KEY_UP,this.stopEvent);
         this._goldTip = addChild(new Label("",TextFormatLib.format_0xFFB932_12px)) as Label;
         this._goldTip.x = 14;
         this._goldTip.y = 136;
         this._goldTip.autoSize = TextFieldAutoSize.CENTER;
         this._goldTip.width = 277;
         var _loc9_:Button = addChild(new Button(Globalization.getString("Globalization.37"),null,80)) as Button;
         _loc9_.x = 60;
         var _loc10_:Button = addChild(new Button(Globalization.getString("Globalization.38"),null,80)) as Button;
         _loc10_.x = 168;
         _loc9_.y = _loc10_.y = 170;
         _loc9_.addEventListener(MouseEvent.CLICK,this.onConfirmClick);
         _loc10_.addEventListener(MouseEvent.CLICK,this.onCancelClick);
         this.checkInput();
      }
      
      private function onConfirmClick(param1:MouseEvent) : void
      {
         if(!WorldBoatStrengthenMediator.isOpen)
         {
            if(this._gold > MainData.getInstance().userData.gold_num)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("worldBoatStr.4"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return;
            }
         }
         else if(this._gold > ModuleData.crossServerShipFightGold)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("worldBoatStr.4"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         _obj.num = int(this._input.text);
         this._callBack(_obj);
         close();
      }
      
      private function onCancelClick(param1:MouseEvent) : void
      {
         close();
      }
      
      public function _numfocusOutHandler(param1:FocusEvent) : void
      {
         this.checkInput();
      }
      
      private function checkInput() : void
      {
         var _loc1_:int = int(this._input.text);
         var _loc2_:int = int(this.numArr[this.numArr.length - 1]);
         if(_loc1_ < 1)
         {
            _loc1_ = 1;
         }
         else if(_loc1_ > _loc2_)
         {
            _loc1_ = _loc2_;
         }
         this._input.text = _loc1_.toString();
         this._gold = _loc1_ * BoatStrengthComp.boatStrengthGold;
         this._goldTip.htmlText = StringUtil.substitute(Globalization.getString("MonsterStrength.11"),_loc1_,this._gold);
      }
      
      private function stopEvent(param1:KeyboardEvent) : void
      {
         param1.stopImmediatePropagation();
      }
      
      private function selectClick(param1:MouseEvent) : void
      {
         var _loc2_:int = this.btnArr.indexOf(param1.currentTarget);
         var _loc3_:int = 0;
         while(_loc3_ < this.btnArr.length)
         {
            if(_loc3_ == _loc2_)
            {
               this.btnArr[_loc3_].enabled = false;
               this.btnArr[_loc3_].filters = [];
               this.btnArr[_loc3_].goState(2);
               this._input.text = this.btnArr[_loc3_].name;
               this.checkInput();
            }
            else
            {
               this.btnArr[_loc3_].enabled = true;
               this.btnArr[_loc3_].goState(0);
            }
            _loc3_++;
         }
      }
      
      private function textInputHandler(param1:Event) : void
      {
         this.checkInput();
      }
      
      override public function show(param1:Object) : void
      {
         this.checkInput();
      }
      
      override public function dispose() : void
      {
         this._input.removeEventListener(FocusEvent.FOCUS_OUT,this._numfocusOutHandler);
         this._input.removeEventListener(KeyboardEvent.KEY_DOWN,this.stopEvent);
         this._input.removeEventListener(KeyboardEvent.KEY_UP,this.stopEvent);
         super.dispose();
      }
   }
}

