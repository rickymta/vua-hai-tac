package collections.view.mount
{
   import collections.view.*;
   import collections.view.preview.MountPreview;
   import game.manager.XmlManager;
   import mmo.ui.control.customTooltip.CustomToolTipManager;
   import mmo.ui.control.customTooltip.HeroNameToolTip;
   import mmo.ui.control.customTooltip.IToolTipAble;
   import util.HTMLForTextField;
   
   public class MountSlotUI extends SlotUI implements IToolTipAble
   {
      
      public function MountSlotUI()
      {
         super(70,70);
         this.previewClazz = MountPreview;
         previewPopupWidth = 391;
         previewPopupHeight = 350;
      }
      
      override public function setData(id:uint) : void
      {
         this.tid = id;
         this.imgURL = XmlManager.mountsRidingHash[id].@headicon;
         loadImage(imgURL);
         CustomToolTipManager.instance.add(this);
      }
      
      public function get toolTipData() : Object
      {
         var name:String = XmlManager.mountsRidingHash[tid].@name;
         return HTMLForTextField.getFontTag(name,16777215,12,"Verdana");
      }
      
      public function get toolTipContentClass() : Class
      {
         return HeroNameToolTip;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         CustomToolTipManager.instance.remove(this);
      }
      
      override protected function getItemName(id:int) : String
      {
         return XmlManager.mountsRidingHash[id].@name;
      }
   }
}

