package copy.view
{
   import copy.view.mc.HeroCopyPassWindow;
   import flash.display.Sprite;
   import flash.geom.Point;
   
   public class HeroCopyPassModel extends AbstractCopyPassModel
   {
      
      public function HeroCopyPassModel()
      {
         super();
      }
      
      override protected function getEffectPosition() : Point
      {
         return new Point(183,70);
      }
      
      override protected function getUI() : Sprite
      {
         return new HeroCopyPassWindow();
      }
      
      override public function setData(param1:Object) : void
      {
         $ui.setContent(param1.heroName,param1.heroCopyName,param1.heroFaceUrl);
      }
   }
}

