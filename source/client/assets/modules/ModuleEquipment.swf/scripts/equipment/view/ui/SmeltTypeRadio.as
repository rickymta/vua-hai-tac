package equipment.view.ui
{
   import equipment.data.SmeltManager;
   import flash.display.Sprite;
   import flash.events.Event;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.button.RadioButton;
   import mmo.ui.event.ButtonEvent;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class SmeltTypeRadio extends Sprite
   {
      
      public var bellyRadio:RadioButton;
      
      public var selButtonId:int = 0;
      
      public var smeltRadioBtnArr:Array;
      
      public function SmeltTypeRadio()
      {
         super();
         this.bellyRadio = new RadioButton("",TextFormatLib.format_0xffed89_12px);
         this.bellyRadio.selRadioId = 0;
         this.bellyRadio.isCheck = true;
         this.addChild(this.bellyRadio);
         this.smeltRadioBtnArr = [this.bellyRadio];
      }
      
      public function getGoldSmeltType() : void
      {
         var _loc4_:RadioButton = null;
         var _loc1_:Array = SmeltManager.getSmeltGoldType();
         var _loc2_:int = int(_loc1_.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = new RadioButton(StringUtil.substitute(Globalization.ronglianjinbi,_loc1_[_loc3_].needGold,_loc1_[_loc3_].addQuality),TextFormatLib.format_0xffed89_12px,null,false,UIManager.getMultiUISkin("btn_radio2"));
            _loc4_.selRadioId = _loc1_[_loc3_].highProductType;
            _loc4_.y = (_loc3_ + 1) * 23;
            this.smeltRadioBtnArr.push(_loc4_);
            this.addChild(_loc4_);
            _loc3_++;
         }
      }
      
      public function setRadioName(param1:String) : void
      {
         var _loc2_:RadioButton = null;
         for each(_loc2_ in this.smeltRadioBtnArr)
         {
            _loc2_.gpName = param1;
            _loc2_.addEventListener(ButtonEvent.Button_turnOn,this.selButtonHandler);
         }
      }
      
      private function selButtonHandler(param1:Event) : void
      {
         this.selButtonId = (param1.target as RadioButton).selRadioId;
      }
      
      public function setTypeRadioStatus(param1:Boolean, param2:Array) : void
      {
         var _loc3_:RadioButton = null;
         for each(_loc3_ in this.smeltRadioBtnArr)
         {
            _loc3_.mouseEnabled = param1;
            _loc3_.filters = param2;
         }
      }
   }
}

