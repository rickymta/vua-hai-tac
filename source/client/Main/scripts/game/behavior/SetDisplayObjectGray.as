package game.behavior
{
   import flash.display.DisplayObject;
   import mmo.ext.filter.FilterLib;
   
   public class SetDisplayObjectGray extends AbstractBehabior
   {
      
      private var _oldFilter:Array;
      
      public function SetDisplayObjectGray()
      {
         super();
      }
      
      override public function addBehaviorAt(param1:Object, ... rest) : void
      {
         super.addBehaviorAt.apply(null,[param1].concat(rest));
         var _loc3_:DisplayObject = getTarget() as DisplayObject;
         this._oldFilter = _loc3_.filters;
         var _loc4_:Array = this._oldFilter.slice() || [];
         _loc4_.push(FilterLib.enbaleFilter);
         _loc3_.filters = _loc4_;
      }
      
      override public function removeBehavior() : void
      {
         var _loc1_:DisplayObject = getTarget() as DisplayObject;
         _loc1_.filters = this._oldFilter;
         this._oldFilter.length = 0;
         this._oldFilter = null;
         super.removeBehavior();
      }
   }
}

