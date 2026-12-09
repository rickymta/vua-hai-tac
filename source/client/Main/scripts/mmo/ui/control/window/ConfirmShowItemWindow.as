package mmo.ui.control.window
{
   public class ConfirmShowItemWindow extends ConfirmWindow
   {
      
      public function ConfirmShowItemWindow(param1:String, param2:Array = null, param3:Function = null, param4:Function = null, param5:int = 0)
      {
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:Array = null;
         var _loc9_:Slot_Num = null;
         super(param1,param3,param4,param5);
         if(param2)
         {
            _loc6_ = int(param2.length);
            _loc7_ = 0;
            while(_loc7_ < _loc6_)
            {
               if(param2[_loc7_] != "")
               {
                  _loc8_ = String(param2[_loc7_]).split("|");
                  _loc9_ = new Slot_Num();
                  _loc9_.setData(_loc8_[0],_loc8_[1]);
                  _loc9_.y = label.textHeight + 5;
                  _loc9_.x = label.x + (label.textWidth - _loc6_ * 60) / 2 + 60 * _loc7_;
                  addChild(_loc9_);
               }
               _loc7_++;
            }
         }
      }
   }
}

import mmo.ext.filter.FilterLib;
import mmo.ext.font.TextFormatLib;
import mmo.ui.control.UISprite;
import mmo.ui.control.label.Label;
import mmo.ui.control.slot.Slot;
import mmo.ui.control.slot.SlotTemplete;

class Slot_Num extends UISprite
{
   
   private var st:Slot;
   
   private var txt_num:Label;
   
   public function Slot_Num()
   {
      super();
      this.st = new Slot();
      addChild(this.st);
      this.txt_num = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
      this.txt_num.x = 50;
      this.txt_num.y = 30;
      addChild(this.txt_num);
   }
   
   public function setData(param1:int, param2:int) : void
   {
      var _loc3_:SlotTemplete = new SlotTemplete();
      _loc3_.tempID = param1;
      this.st.setItem(_loc3_);
      if(param2 == 0)
      {
         return;
      }
      this.txt_num.text = "* " + param2;
   }
}
