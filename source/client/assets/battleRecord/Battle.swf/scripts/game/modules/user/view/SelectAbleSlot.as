package game.modules.user.view
{
   import game.manager.UIManager;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.slot.Slot;
   
   public final class SelectAbleSlot extends Slot
   {
      
      private var selectSkin:UISkin;
      
      private var selectSkinName:String = "selected_general";
      
      public function SelectAbleSlot(param1:String = null)
      {
         super(null);
         if(param1 != null)
         {
            this.selectSkinName = param1;
         }
         this.selectSkin = UIManager.getUISkin(this.selectSkinName);
         this.selectSkin.setSize(56,56);
         this.selectSkin.x = -4;
         this.selectSkin.y = -4;
         this.selectSkin.visible = false;
         this.addChild(this.selectSkin);
      }
      
      public function selectState() : void
      {
         if(this.selectSkin)
         {
            this.selectSkin.visible = true;
         }
      }
      
      public function unSelect() : void
      {
         this.selectSkin.visible = false;
      }
   }
}

