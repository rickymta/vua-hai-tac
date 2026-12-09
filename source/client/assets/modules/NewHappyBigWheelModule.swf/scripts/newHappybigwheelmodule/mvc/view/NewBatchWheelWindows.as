package newHappybigwheelmodule.mvc.view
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
   import game.Environment;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import newHappybigwheelmodule.mvc.model.NewHappyBigWheelProxy;
   import util.Globalization;
   import util.ModelUtilities;
   import util.TextStyle;
   import util.time.TimeManager;
   
   public class NewBatchWheelWindows extends PopUpWindow
   {
      
      public static const NAME:String = "Newhappybigwheelmodule.mvc.view.NewBatchWheelWindows";
      
      private var btnArr:Array = [];
      
      private var _input:TextField;
      
      private var _goldTip:Label;
      
      private var numArr:Array = [10,20,50,100];
      
      private var _gold:int;
      
      private var _type:int;
      
      private var _freeNum:int;
      
      private var _goldNum:int;
      
      private var _oneGold:int;
      
      public function NewBatchWheelWindows(param1:int, param2:int, param3:int, param4:int)
      {
         var _loc14_:Button = null;
         super(306,212);
         this._freeNum = param1;
         this._goldNum = param2;
         this._oneGold = param3;
         this._type = param4;
         title = Globalization.getString("HappyBigWheelModule.13");
         var _loc5_:UISkin = addChild(UIManager.getUISkin("pane_bg_light")) as UISkin;
         _loc5_.x = 6;
         _loc5_.y = 30;
         _loc5_.setSize(292,136);
         var _loc6_:UISkin = addChild(UIManager.getUISkin("train_bg")) as UISkin;
         _loc6_.x = 16;
         _loc6_.y = 40;
         _loc6_.setSize(272,64);
         var _loc7_:int = 0;
         while(_loc7_ < this.numArr.length)
         {
            _loc14_ = new Button(String(this.numArr[_loc7_]),null,52,UIManager.getMultiUISkin("BatchStrengthen_" + _loc7_));
            _loc14_.x = 30 + 62 * _loc7_;
            _loc14_.y = 46;
            _loc14_.name = this.numArr[_loc7_];
            _loc14_.addEventListener(MouseEvent.CLICK,this.selectClick);
            this.addChild(_loc14_);
            this.btnArr.push(_loc14_);
            _loc7_++;
         }
         var _loc8_:Label = addChild(new Label(Globalization.getString("HappyBigWheelModule.9"),TextFormatLib.format_0xFFB932_14px)) as Label;
         var _loc9_:Label = addChild(new Label(Globalization.getString("DigTreasure.13"),TextFormatLib.format_0xFFB932_14px)) as Label;
         _loc8_.x = 60;
         _loc9_.x = 212;
         _loc8_.y = _loc9_.y = 110;
         var _loc10_:UISkin = addChild(UIManager.getUISkin("text_bg_11")) as UISkin;
         _loc10_.x = 128;
         _loc10_.y = 110;
         _loc10_.setSize(82,22);
         this._input = addChild(new TextField()) as TextField;
         this._input.x = 128;
         this._input.y = 111;
         this._input.width = 76;
         this._input.height = 18;
         this._input.type = TextFieldType.INPUT;
         this._input.restrict = "0-9";
         var _loc11_:TextFormat = new TextFormat("Verdana",14,16777215);
         _loc11_.align = TextFormatAlign.CENTER;
         this._input.defaultTextFormat = _loc11_;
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
         var _loc12_:Button = addChild(new Button(Globalization.getString("Globalization.37"),null,80)) as Button;
         _loc12_.x = 60;
         var _loc13_:Button = addChild(new Button(Globalization.getString("Globalization.38"),null,80)) as Button;
         _loc13_.x = 168;
         _loc12_.y = _loc13_.y = 170;
         _loc12_.addEventListener(MouseEvent.CLICK,this.onConfirmClick);
         _loc13_.addEventListener(MouseEvent.CLICK,this.onCancelClick);
         this.checkInput();
      }
      
      private function getHappyBigWheelActivityType() : Boolean
      {
         var _loc3_:XML = null;
         var _loc5_:Boolean = false;
         var _loc6_:int = 0;
         var _loc7_:String = null;
         var _loc8_:String = null;
         var _loc9_:String = null;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc14_:Number = NaN;
         var _loc15_:int = 0;
         var _loc1_:Boolean = false;
         var _loc2_:XMLList = XmlManager.HappyBigWheel.children();
         var _loc4_:* = int(_loc2_.length() - 1);
         while(_loc4_ > -1)
         {
            _loc3_ = _loc2_[_loc4_];
            _loc6_ = int(_loc3_.@id);
            _loc7_ = _loc3_.@showtime;
            _loc8_ = _loc3_.@starttime;
            _loc9_ = _loc3_.@endtime;
            _loc10_ = Number(ModelUtilities.timeArrayToNumber(String(Environment.loadingParams.openDateTime).split(TextStyle.CHAR_HYPHEN)));
            _loc11_ = Number(ModelUtilities.timeStringToNumber(_loc7_));
            if(_loc10_ <= _loc11_)
            {
               _loc5_ = true;
            }
            if(_loc5_)
            {
               _loc12_ = Number(ModelUtilities.timeStringToNumber(_loc8_));
               _loc13_ = Number(ModelUtilities.timeStringToNumber(_loc9_));
               _loc14_ = Number(TimeManager.getInstance().getTime());
               if(_loc14_ > _loc12_ && _loc14_ < _loc13_)
               {
                  _loc15_ = int(_loc3_.attribute("activityType"));
                  if(_loc15_ == 1)
                  {
                     _loc1_ = true;
                  }
                  break;
               }
            }
            _loc4_--;
         }
         return _loc1_;
      }
      
      private function onConfirmClick(param1:MouseEvent) : void
      {
         if(!this.getHappyBigWheelActivityType())
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("notice.2"),
               "textFormat":TextFormatLib.format_verdana_0xff0000_12px
            });
            return;
         }
         if(this._gold > MainData.getInstance().userData.gold_num)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("worldBoatStr.4"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         var _loc2_:int = int(MainData.getInstance().bagData.userBag.getLastGridsNum());
         var _loc3_:int = int(MainData.getInstance().bagData.temBag.getLastGridsNum());
         if(_loc2_ + _loc3_ < int(this._input.text))
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("allBlueFish.15"),
               "textFormat":TextFormatLib.format_verdana_0xff0000_12px
            });
            return;
         }
         var _loc4_:NewHappyBigWheelProxy = AppFacade.instance.retrieveProxy(NewHappyBigWheelProxy.NAME) as NewHappyBigWheelProxy;
         _loc4_.roll(this._type,int(this._input.text),false);
         close();
      }
      
      private function onCancelClick(param1:MouseEvent) : void
      {
         close();
      }
      
      private function textInputHandler(param1:Event) : void
      {
         this.checkInput();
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
         else if(_loc1_ > this._goldNum)
         {
            _loc1_ = this._goldNum;
         }
         this._input.text = _loc1_.toString();
         _loc1_ -= this._freeNum;
         this._gold = _loc1_ * this._oneGold;
         if(_loc1_ <= 0)
         {
            this._goldTip.htmlText = "";
         }
         else
         {
            this._goldTip.htmlText = StringUtil.substitute(Globalization.getString("HappyBigWheelModule.8"),_loc1_,this._gold);
         }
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

