package scorechangegoods.view
{
   import mmo.ui.control.UISkin;
   import mmo.ui.control.tab.MouseTabButton;
   
   public class ScoreChangeGoodsMouseTabButton extends MouseTabButton
   {
      
      private var _para:Object;
      
      public function ScoreChangeGoodsMouseTabButton(param1:String = "", param2:Boolean = false, param3:Boolean = false, param4:Vector.<UISkin> = null, param5:String = null)
      {
         super(param1,param2,param3,param4,param5);
      }
      
      public function get para() : Object
      {
         return this._para;
      }
      
      public function set para(param1:Object) : void
      {
         this._para = param1;
      }
   }
}

