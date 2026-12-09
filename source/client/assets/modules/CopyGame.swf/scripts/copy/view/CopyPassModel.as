package copy.view
{
   import copy.ui.CopyPassUI;
   import flash.display.Sprite;
   import game.xmlParsers.copy.Copy;
   import mmo.ui.control.slot.SlotTemplete;
   
   public class CopyPassModel extends AbstractCopyPassModel
   {
      
      public function CopyPassModel()
      {
         super();
      }
      
      override protected function getUI() : Sprite
      {
         return new CopyPassUI();
      }
      
      override protected function clear() : void
      {
         $ui.spendBellyValue.text = "";
         $ui.powerValue.text = "";
         $ui.getItem.clearInfo();
      }
      
      override public function setData(param1:Object) : void
      {
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc5_:Number = NaN;
         var _loc6_:SlotTemplete = null;
         var _loc2_:Copy = param1 as Copy;
         $ui.title.text = _loc2_.name;
         $ui.spendBellyValue.text = _loc2_.awardBeLi.toString();
         $ui.powerValue.text = _loc2_.awardExperience.toString();
         if(_loc2_.awardItem != "")
         {
            _loc3_ = _loc2_.awardItem.toString().split("|");
            _loc4_ = int(_loc3_[0]);
            _loc5_ = int(_loc3_[1]);
            _loc6_ = new SlotTemplete();
            _loc6_.tempID = _loc4_;
            _loc6_.num = _loc5_;
            $ui.getItem.setItem(_loc6_,false,false,false,false);
         }
         else
         {
            $ui.getItem.visible = false;
         }
      }
   }
}

