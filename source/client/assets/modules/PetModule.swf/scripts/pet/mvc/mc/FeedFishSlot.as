package pet.mvc.mc
{
   import flash.events.MouseEvent;
   import game.items.framework.interfaces.IBasicInterface;
   import game.items.framework.templates.Template_Fish;
   import game.manager.UrlManager;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.slot.Slot;
   
   public class FeedFishSlot extends Slot
   {
      
      public function FeedFishSlot(param1:UISkin = null)
      {
         super(param1);
         _maskSp.visible = false;
         _slotbg.visible = false;
         addEventListener(MouseEvent.MOUSE_DOWN,this.downHandler);
         addEventListener(MouseEvent.MOUSE_UP,this.upHandler);
      }
      
      private function upHandler(param1:MouseEvent) : void
      {
         this._itemSp.y = 0;
         this.overbg.y = 0;
      }
      
      private function downHandler(param1:MouseEvent) : void
      {
         this._itemSp.y = 2;
         this.overbg.y = 2;
      }
      
      override protected function getItemImg(param1:IBasicInterface) : String
      {
         return UrlManager.getItemImgUrl(Template_Fish(param1).feedIcon);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

