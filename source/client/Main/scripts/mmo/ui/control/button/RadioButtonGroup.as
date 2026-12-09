package mmo.ui.control.button
{
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import mmo.ui.control.UISprite;
   
   public class RadioButtonGroup extends UISprite
   {
      
      public static const RADIO_CHANGE:String = "radioChange";
      
      public static const RADIO_LINE:String = "line";
      
      public static const RADIO_ROW:String = "row";
      
      private static const NAME_MAP:Object = {};
      
      private var _selectedIndex:int;
      
      private var _btnNames:Array;
      
      private var _btnArr:Vector.<RadioButton>;
      
      private var _direction:String;
      
      private var _format:TextFormat;
      
      private var _space:Number;
      
      private var _name:String;
      
      public function RadioButtonGroup(param1:TextFormat = null)
      {
         super();
         this._btnNames = [];
         this._space = 0;
         this._direction = RADIO_ROW;
         this._format = param1;
         addEventListener(Event.ADDED_TO_STAGE,this.onAddedToStage);
         addEventListener(Event.REMOVED_FROM_STAGE,this.onRemovedFromStage);
      }
      
      private static function getGroupName() : String
      {
         var _loc1_:String = Math.random().toString();
         if(NAME_MAP.hasOwnProperty(_loc1_))
         {
            _loc1_ = getGroupName();
         }
         NAME_MAP[_loc1_] = 1;
         return _loc1_;
      }
      
      private static function regGroup(param1:RadioButtonGroup) : void
      {
         param1.setGroupName(getGroupName());
      }
      
      private static function unregGroup(param1:RadioButtonGroup) : void
      {
         delete NAME_MAP[param1._name];
      }
      
      public function get direction() : String
      {
         return this._direction;
      }
      
      public function set direction(param1:String) : void
      {
         this._direction = param1;
      }
      
      public function get btnNames() : Array
      {
         return this._btnNames;
      }
      
      public function set btnNames(param1:Array) : void
      {
         this._btnNames = param1;
         this.creatBtns();
      }
      
      public function get space() : Number
      {
         return this._space;
      }
      
      public function set space(param1:Number) : void
      {
         this._space = param1;
         if(this._btnArr)
         {
            this.refreshLayout();
         }
      }
      
      private function refreshLayout() : void
      {
         var _loc1_:* = undefined;
         for(_loc1_ in this._btnArr)
         {
            this._btnArr[_loc1_].y = (this._btnArr[_loc1_].height + this._space) * _loc1_;
         }
      }
      
      public function get selectedIndex() : int
      {
         return this._selectedIndex;
      }
      
      public function set selectedIndex(param1:int) : void
      {
         if(param1 < 0)
         {
            this._selectedIndex = param1;
            return;
         }
         this._btnArr[param1] && this._btnArr[param1].dispatchEvent(new MouseEvent(MouseEvent.CLICK));
      }
      
      private function onRemovedFromStage(param1:Event) : void
      {
         unregGroup(this);
      }
      
      private function onAddedToStage(param1:Event) : void
      {
         regGroup(this);
      }
      
      private function creatBtns() : void
      {
         var _loc3_:RadioButton = null;
         this._btnArr = this._btnArr || Vector.<RadioButton>([]);
         var _loc1_:* = 0;
         var _loc2_:int = int(this._btnNames.length);
         while(_loc1_ < _loc2_)
         {
            _loc3_ = new RadioButton(this._btnNames[_loc1_++],this._format);
            if(this._direction == RADIO_LINE)
            {
               _loc3_.x = _loc1_ - 1 == 0 ? 0 : this._space + width;
            }
            else if(this._direction == RADIO_ROW)
            {
               _loc3_.y = _loc1_ - 1 == 0 ? 0 : this._space + height;
            }
            _loc3_.addEventListener(MouseEvent.CLICK,this.onClick);
            this._btnArr.push(addChild(_loc3_));
         }
      }
      
      public function setGroupName(param1:String) : void
      {
         var _loc3_:RadioButton = null;
         this._name = param1;
         var _loc2_:int = numChildren;
         for each(_loc3_ in this._btnArr)
         {
            _loc3_.gpName = this._name;
         }
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         var _loc2_:RadioButton = param1.target as RadioButton;
         var _loc3_:int = this._btnArr.indexOf(_loc2_);
         if(this._selectedIndex != _loc3_)
         {
            this._selectedIndex = _loc3_;
            dispatchEvent(new DataEvent(RADIO_CHANGE,false,false,this._selectedIndex.toString()));
         }
      }
   }
}

