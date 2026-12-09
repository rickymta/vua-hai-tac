package cruise.view.mc.component
{
   import cruise.manager.CruiseManager;
   import flash.events.Event;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.CheckBox;
   import mmo.ui.control.label.Label;
   import mmo.ui.event.ButtonEvent;
   import util.Globalization;
   
   public class DirectionPane extends UISprite
   {
      
      public var alreadySaveArr:Array;
      
      public var newSaveArr:Array;
      
      public var rafimyIdArr:Array;
      
      private var _chooseItemArr:Array = [];
      
      private var _selectItem:ChooseItem;
      
      private var _islandIndex:int;
      
      private var _checkBox:CheckBox;
      
      public function DirectionPane(param1:Array, param2:Array, param3:Array)
      {
         super();
         this.alreadySaveArr = param1;
         this.newSaveArr = param2;
         this.rafimyIdArr = param3;
         this.initUI();
      }
      
      private function initUI() : void
      {
         var _loc5_:ChooseItem = null;
         var _loc1_:Label = new Label(Globalization.getString("mystreySail.19"),TextFormatLib.format_verdana_0xffed89_14px);
         _loc1_.x = 8;
         _loc1_.y = 28;
         _loc1_.autoSize = "center";
         _loc1_.width = 330;
         addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("line2");
         _loc2_.width = 324;
         _loc2_.x = 10;
         _loc2_.y = 50;
         addChild(_loc2_);
         var _loc3_:int = 0;
         while(_loc3_ < 3)
         {
            _loc5_ = new ChooseItem(0);
            _loc5_.x = 20 + _loc3_ * 110;
            _loc5_.y = 60;
            addChild(_loc5_);
            _loc5_.addEventListener(CruiseManager.SELECT_DIRECTION,this.onSelectDirection);
            this._chooseItemArr.push(_loc5_);
            _loc3_++;
         }
         var _loc4_:Label = new Label(Globalization.getString("mystreySail.22"),TextFormatLib.format_0xFFB932_12px);
         _loc4_.x = 22;
         _loc4_.y = 148;
         addChild(_loc4_);
         this._checkBox = new CheckBox(Globalization.getString("mystreySail.23"),TextFormatLib.format_0xFFB932_12px);
         this._checkBox.x = 124;
         this._checkBox.y = 206;
         addChild(this._checkBox);
         this._checkBox.addEventListener(ButtonEvent.Button_Update,this.onCheckBoxUpdate);
      }
      
      private function onSelectDirection(param1:Event) : void
      {
         if(this._selectItem != null)
         {
            this._selectItem.resetBtn();
         }
         this._selectItem = param1.target as ChooseItem;
         var _loc2_:String = this.newSaveArr[this._islandIndex];
         var _loc3_:Array = _loc2_.split(",");
         _loc3_[1] = this._selectItem.nodeId;
         this.newSaveArr[this._islandIndex] = _loc3_[0] + "," + _loc3_[1];
      }
      
      private function onCheckBoxUpdate(param1:Event) : void
      {
         var _loc2_:String = this.newSaveArr[this._islandIndex];
         var _loc3_:Array = _loc2_.split(",");
         _loc3_[0] = this._checkBox.isCheck ? 1 : 0;
         this.newSaveArr[this._islandIndex] = _loc3_[0] + "," + _loc3_[1];
      }
      
      public function updateData(param1:int) : void
      {
         var _loc3_:ChooseItem = null;
         var _loc4_:String = null;
         var _loc5_:Array = null;
         this._islandIndex = param1;
         var _loc2_:int = 0;
         while(_loc2_ < this._chooseItemArr.length)
         {
            _loc3_ = this._chooseItemArr[_loc2_] as ChooseItem;
            if(_loc2_ == 2)
            {
               _loc3_.updateUI(0);
            }
            else
            {
               _loc3_.updateUI(this.rafimyIdArr[this._islandIndex],_loc2_);
            }
            if(Boolean(this.newSaveArr) && this.newSaveArr.length != 0)
            {
               _loc4_ = this.newSaveArr[this._islandIndex];
               _loc5_ = _loc4_.split(",");
               this._checkBox.isCheck = Boolean(int(_loc5_[0]));
               if(_loc3_.nodeId == int(_loc5_[1]))
               {
                  this._selectItem = _loc3_;
                  _loc3_.setBtn();
               }
            }
            _loc2_++;
         }
      }
   }
}

