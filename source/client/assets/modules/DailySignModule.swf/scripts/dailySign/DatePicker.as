package dailySign
{
   import flash.display.DisplayObject;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextFieldAutoSize;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class DatePicker extends UISprite
   {
      
      private var _firstDayOfWeek:uint = 1;
      
      private var _showToday:Boolean;
      
      private var _selectableRangeStart:Date = new Date(1900,0,1);
      
      private var _selectableRangeEnd:Date = new Date(2999,11,31);
      
      private var daysMonthArray:Array = new Array(31,28,31,30,31,30,31,31,30,31,30,31);
      
      private var mCount:Number;
      
      private var yCount:Number;
      
      private var _disallowPrev:Boolean;
      
      private var _disallowNext:Boolean;
      
      private var _inited:Boolean;
      
      private var board:UISkin;
      
      private var nextBtn:Button;
      
      private var prevBtn:Button;
      
      private var calendar:UISprite;
      
      private var monthTf:Label;
      
      private var gridCont:UISprite;
      
      protected var _tfmMonth:Label;
      
      private var _disabled:Boolean;
      
      private var _width:int;
      
      private var _height:int;
      
      public var gridItemTf:Label;
      
      public var gridItemBg:UISkin;
      
      public var signData:Object;
      
      private var notSignArr:Array;
      
      private var predays:int;
      
      private var nextDays:int;
      
      public function DatePicker(param1:int, param2:int, param3:Boolean = true, param4:Boolean = true)
      {
         super();
         this.board = UIManager.getUISkin("black_bg3");
         this.board.setSize(param1,param2);
         this.addChild(this.board);
         this._disabled = param3;
         if(param4)
         {
            addEventListener(Event.ADDED_TO_STAGE,this.onAdd2StageInit);
         }
      }
      
      private function onAdd2StageInit(param1:Event) : void
      {
         this.init();
         removeEventListener(Event.ADDED_TO_STAGE,this.onAdd2StageInit);
      }
      
      public function init() : void
      {
         if(this._inited)
         {
            return;
         }
         this.nextBtn = new Button("",null,23,UIManager.getMultiUISkin("button_right"));
         this.nextBtn.x = this.width - 120;
         this.nextBtn.y = 5;
         this.nextBtn.buttonMode = true;
         this.nextBtn.addEventListener(MouseEvent.CLICK,this.onNextClick);
         this.addChild(this.nextBtn);
         this.prevBtn = new Button("",null,23,UIManager.getMultiUISkin("button_left"));
         this.prevBtn.x = 110;
         this.prevBtn.y = 5;
         this.prevBtn.buttonMode = true;
         this.prevBtn.addEventListener(MouseEvent.CLICK,this.onPrevClick);
         this.addChild(this.prevBtn);
         var _loc1_:UISprite = new UISprite();
         _loc1_.x = 5;
         _loc1_.y = 25;
         this.addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("signDayTitle");
         _loc2_.x = -1;
         _loc2_.y = 3;
         _loc1_.addChild(_loc2_);
         this.calendar = new UISprite();
         this.calendar.x = 5;
         this.addChild(this.calendar);
         this.monthTf = new Label("",TextFormatLib.format_0xffeda0_14px,[FilterLib.glow_0x272727]);
         this.monthTf.autoSize = TextFieldAutoSize.CENTER;
         this.monthTf.y = 5;
         this.monthTf.x = this.width / 2 - this.monthTf.width / 2;
         this.calendar.addChild(this.monthTf);
         this.gridCont = new UISprite();
         this.calendar.addChild(this.gridCont);
         this.drawDateGrid(TimeManager.getInstance().getMonth(),TimeManager.getInstance().getYear());
         this._inited = true;
      }
      
      private function onNextClick(param1:MouseEvent) : void
      {
         if(this._disallowNext)
         {
            return;
         }
         this.clearDateGrid();
         if(this.mCount == 11)
         {
            this.mCount = 0;
            ++this.yCount;
         }
         else
         {
            ++this.mCount;
         }
         this.drawDateGrid(this.mCount,this.yCount);
         dispatchEvent(new Event(Event.SCROLL));
      }
      
      private function onPrevClick(param1:MouseEvent) : void
      {
         if(this._disallowPrev)
         {
            return;
         }
         this.clearDateGrid();
         if(this.mCount == 0)
         {
            this.mCount = 11;
            --this.yCount;
         }
         else
         {
            --this.mCount;
         }
         this.drawDateGrid(this.mCount,this.yCount);
         dispatchEvent(new Event(Event.SCROLL));
      }
      
      public function drawDateGrid(param1:Number, param2:Number, param3:Object = null) : void
      {
         var _loc11_:int = 0;
         var _loc12_:DateList = null;
         var _loc13_:* = undefined;
         var _loc14_:int = 0;
         if(param3)
         {
            this.signData = param3;
         }
         this.monthTf.text = StringUtil.substitute(Globalization.getString("daySign.14"),param2,param1 + 1);
         if(param1 == 0)
         {
            this.predays = 31;
         }
         else
         {
            this.predays = param2 % 4 == 0 && param1 - 1 == 1 ? 29 : int(this.daysMonthArray[param1 - 1]);
         }
         var _loc4_:int = param2 % 4 == 0 && param1 == 1 ? 29 : int(this.daysMonthArray[param1]);
         if(param1 == 11)
         {
            this.nextDays = 31;
         }
         else
         {
            this.nextDays = param2 % 4 == 0 && param1 + 1 == 1 ? 29 : int(this.daysMonthArray[param1 + 1]);
         }
         var _loc5_:Date = new Date(param2,param1,1);
         var _loc6_:Date = new Date(param2,param1,_loc4_);
         var _loc7_:int = _loc5_.getDay() - this.firstDayOfWeek;
         var _loc8_:int = _loc6_.getDay() + this.firstDayOfWeek;
         var _loc9_:int = _loc5_.getDay();
         while(_loc7_ < 0)
         {
            _loc7_ += 7;
         }
         var _loc10_:int = 1;
         this.gridCont.clearAllChild(this.gridCont);
         _loc11_ = 0;
         while(_loc11_ < _loc7_)
         {
            _loc12_ = new DateList();
            if(param1 == 0)
            {
               _loc12_.name = param2 - 1 + "12" + this.getNum(this.predays - _loc7_ + _loc11_ + 1);
            }
            else
            {
               _loc12_.name = param2 + this.getNum(param1) + this.getNum(this.predays - _loc7_ + _loc11_ + 1);
            }
            _loc12_.x = _loc11_ * 50;
            _loc12_.y = _loc10_ * 28 + 30;
            _loc12_.mouseChildren = false;
            for(_loc13_ in this.signData)
            {
               if(this.signData[_loc13_].toString().substr(0,8) == _loc12_.name)
               {
                  _loc12_.sign.visible = true;
               }
            }
            _loc12_.setDate(this.predays - _loc7_ + _loc11_ + 1,true);
            this.gridCont.addChild(_loc12_);
            _loc11_++;
         }
         _loc11_ = 1;
         while(_loc11_ <= _loc4_)
         {
            if(_loc7_ == 0 && _loc11_ != 1)
            {
               _loc10_++;
            }
            _loc12_ = new DateList();
            _loc12_.name = param2 + this.getNum(param1 + 1) + this.getNum(_loc11_);
            _loc12_.x = _loc7_ * 50;
            _loc12_.y = _loc10_ * 28 + 30;
            _loc12_.mouseChildren = false;
            for(_loc13_ in this.signData)
            {
               if(this.signData[_loc13_].toString().substr(0,8) == _loc12_.name)
               {
                  _loc12_.sign.visible = true;
               }
            }
            _loc12_.setDate(_loc11_);
            this.gridCont.addChild(_loc12_);
            if(_loc7_ == 6)
            {
               _loc7_ = 0;
            }
            else
            {
               _loc7_++;
            }
            if(_loc9_ == 6)
            {
               _loc9_ = 0;
            }
            else
            {
               _loc9_++;
            }
            ++_loc5_.date;
            _loc11_++;
         }
         if(_loc10_ <= 5)
         {
            _loc11_ = 1;
            while(_loc11_ <= this.nextDays)
            {
               if(_loc8_ > 7 || _loc8_ == 1)
               {
                  _loc10_++;
                  _loc8_ = 1;
               }
               if(_loc10_ > 6)
               {
                  break;
               }
               _loc12_ = new DateList();
               if(param1 == 11)
               {
                  _loc12_.name = param2 + 1 + "01" + this.getNum(_loc11_);
               }
               else
               {
                  _loc12_.name = param2 + this.getNum(param1 + 2) + this.getNum(_loc11_);
               }
               _loc12_.x = (_loc8_ - 1) * 50;
               _loc12_.y = _loc10_ * 28 + 30;
               _loc12_.mouseChildren = false;
               for(_loc13_ in this.signData)
               {
                  if(this.signData[_loc13_].toString().substr(0,8) == _loc12_.name)
                  {
                     _loc12_.sign.visible = true;
                  }
               }
               _loc12_.setDate(_loc11_,true);
               this.gridCont.addChild(_loc12_);
               _loc8_++;
               _loc11_++;
            }
         }
         else
         {
            _loc14_ = 1;
            while(_loc8_ <= 7)
            {
               _loc12_ = new DateList();
               if(param1 == 11)
               {
                  _loc12_.name = param2 + 1 + "01" + this.getNum(_loc14_);
               }
               else
               {
                  _loc12_.name = param2 + this.getNum(param1 + 2) + this.getNum(_loc14_);
               }
               _loc12_.x = (_loc8_ - 1) * 50;
               _loc12_.y = _loc10_ * 28 + 30;
               _loc12_.mouseChildren = false;
               for(_loc13_ in this.signData)
               {
                  if(this.signData[_loc13_].toString().substr(0,8) == _loc12_.name)
                  {
                     _loc12_.sign.visible = true;
                  }
               }
               _loc12_.setDate(_loc14_,true);
               this.gridCont.addChild(_loc12_);
               _loc14_++;
               _loc8_++;
            }
         }
         this.mCount = param1;
         this.yCount = param2;
         this._disallowPrev = this.selectableRangeStart.valueOf() >= new Date(this.yCount,this.mCount,1).valueOf();
         this._disallowNext = this.selectableRangeEnd.valueOf() <= _loc6_.valueOf();
      }
      
      public function noSign(param1:Array, param2:Array) : Array
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         this.notSignArr = [];
         if(param2[0] > param1[0])
         {
            _loc3_ = int(param1[2]);
            _loc4_ = int(param2[2]);
            _loc5_ = int(param1[1]) + 1;
            _loc6_ = int(param2[1]) - 1;
            _loc7_ = param1[0] % 4 == 0 && param1[1] - 1 == 1 ? 29 : int(this.daysMonthArray[param1[1] - 1]);
            while(_loc3_ <= _loc7_)
            {
               this.notSignArr.push(param1[0] + param1[1] + this.getNum(_loc3_));
               _loc3_++;
            }
            while(_loc5_ <= 12)
            {
               _loc7_ = param1[0] % 4 == 0 && _loc5_ - 1 == 1 ? 29 : int(this.daysMonthArray[_loc5_ - 1]);
               _loc8_ = 1;
               while(_loc8_ <= _loc7_)
               {
                  this.notSignArr.push(param1[0] + this.getNum(_loc5_) + this.getNum(_loc8_));
                  _loc8_++;
               }
               _loc5_++;
            }
            _loc8_ = 1;
            while(_loc8_ <= _loc6_)
            {
               _loc7_ = param2[0] % 4 == 0 && _loc6_ - 1 == 1 ? 29 : int(this.daysMonthArray[_loc6_ - 1]);
               _loc8_ = 1;
               while(_loc8_ <= _loc7_)
               {
                  this.notSignArr.push(param2[0] + this.getNum(_loc6_) + this.getNum(_loc8_));
                  _loc8_++;
               }
               _loc8_++;
            }
            _loc9_ = 1;
            while(_loc9_ < _loc4_)
            {
               this.notSignArr.push(param2[0] + param2[1] + this.getNum(_loc9_));
               _loc9_++;
            }
         }
         else
         {
            if(param2[0] != param1[0])
            {
               return null;
            }
            if(param2[1] == param1[1])
            {
               _loc8_ = int(param1[2]);
               _loc9_ = int(param2[2]);
               while(_loc8_ < _loc9_)
               {
                  this.notSignArr.push(param2[0] + param2[1] + this.getNum(_loc8_));
                  _loc8_++;
               }
            }
            else
            {
               _loc3_ = int(param1[2]);
               _loc4_ = int(param2[2]);
               _loc5_ = int(param1[1]) + 1;
               _loc6_ = int(param2[1]) - 1;
               _loc7_ = param1[0] % 4 == 0 && param1[1] - 1 == 1 ? 29 : int(this.daysMonthArray[param1[1] - 1]);
               while(_loc3_ <= _loc7_)
               {
                  this.notSignArr.push(param2[0] + param1[1] + this.getNum(_loc3_));
                  _loc3_++;
               }
               while(_loc5_ <= _loc6_)
               {
                  _loc7_ = param1[0] % 4 == 0 && _loc5_ - 1 == 1 ? 29 : int(this.daysMonthArray[_loc5_ - 1]);
                  _loc8_ = 1;
                  while(_loc8_ <= _loc7_)
                  {
                     this.notSignArr.push(param2[0] + this.getNum(_loc5_) + this.getNum(_loc8_));
                     _loc8_++;
                  }
                  _loc5_++;
               }
               _loc9_ = 1;
               while(_loc9_ < _loc4_)
               {
                  this.notSignArr.push(param2[0] + param2[1] + this.getNum(_loc9_));
                  _loc9_++;
               }
            }
         }
         return this.notSignArr;
      }
      
      private function clearDateGrid() : void
      {
         var _loc3_:UISprite = null;
         var _loc1_:int = int(this.gridCont.numChildren);
         var _loc2_:* = int(_loc1_ - 1);
         while(_loc2_ >= 0)
         {
            _loc3_ = this.gridCont.getChildAt(_loc2_) as UISprite;
            _loc3_.removeEventListener(MouseEvent.CLICK,this.onDateClick);
            this.gridCont.removeChildAt(_loc2_);
            _loc2_--;
         }
      }
      
      private function onDateClick(param1:MouseEvent) : void
      {
         var _loc2_:Array = (param1.target as DisplayObject).name.split(".");
         this.dispatchEvent(new Event(Event.SELECT));
      }
      
      public function show() : void
      {
         visible = true;
      }
      
      public function hide() : void
      {
         visible = false;
      }
      
      public function get firstDayOfWeek() : uint
      {
         return this._firstDayOfWeek;
      }
      
      public function set firstDayOfWeek(param1:uint) : void
      {
         this._firstDayOfWeek = param1;
      }
      
      public function get selectableRangeStart() : Date
      {
         return this._selectableRangeStart;
      }
      
      public function set selectableRangeStart(param1:Date) : void
      {
         this._selectableRangeStart = param1;
      }
      
      public function get selectableRangeEnd() : Date
      {
         return this._selectableRangeEnd;
      }
      
      private function getNum(param1:int) : String
      {
         return param1 < 10 ? String("0" + param1) : String(param1);
      }
      
      public function set selectableRangeEnd(param1:Date) : void
      {
         this._selectableRangeEnd = param1;
      }
      
      public function get showToday() : Boolean
      {
         return this._showToday;
      }
      
      public function set showToday(param1:Boolean) : void
      {
         if(this._showToday == param1)
         {
            return;
         }
         this._showToday = param1;
         if(this._inited && TimeManager.getInstance().getYear() == this.yCount && TimeManager.getInstance().getMonth() == this.mCount)
         {
            this.clearDateGrid();
            this.drawDateGrid(this.mCount,this.yCount);
         }
      }
   }
}

