package copy.view
{
   import copy.ui.copyGroup.GroupAssaultPassUI;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   
   public class EliteCopyPassModel extends AbstractCopyPassModel
   {
      
      public static const COPY_IN:int = 0;
      
      public static const COPY_OUT:int = 1;
      
      public function EliteCopyPassModel()
      {
         super();
         $ui.backBtn.addEventListener(MouseEvent.CLICK,this.onClick);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         dispatchEvent(new Event("onBackTown"));
      }
      
      override protected function getEffectPosition() : Point
      {
         return new Point(183,70);
      }
      
      override protected function getUI() : Sprite
      {
         return new GroupAssaultPassUI();
      }
      
      override public function setData(param1:Object) : void
      {
         var _loc2_:GroupAssaultPassUI = $ui as GroupAssaultPassUI;
         _loc2_.updateData(param1.awards,param1.items);
      }
      
      override protected function clear() : void
      {
      }
      
      public function setState(param1:int) : void
      {
         var _loc2_:GroupAssaultPassUI = $ui as GroupAssaultPassUI;
         _loc2_.setState(param1);
      }
   }
}

