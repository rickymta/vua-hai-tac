package collections.view.pet
{
   import collections.view.*;
   import collections.view.preview.PetPreview;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import mmo.ui.control.customTooltip.CustomToolTipManager;
   import mmo.ui.control.customTooltip.HeroNameToolTip;
   import mmo.ui.control.customTooltip.IToolTipAble;
   import util.HTMLForTextField;
   
   public class PetSlotUI extends SlotUI implements IToolTipAble
   {
      
      public function PetSlotUI()
      {
         super();
         this.previewClazz = PetPreview;
         previewPopupWidth = 276;
         previewPopupHeight = 340;
      }
      
      override public function setData(id:uint) : void
      {
         this.tid = id;
         this.imgURL = UrlManager.getPetIconUrl(XmlManager.pet.children().(@id == this.tid).attribute("icon"));
         loadImage(imgURL);
         CustomToolTipManager.instance.add(this);
      }
      
      public function get toolTipData() : Object
      {
         var name:String = null;
         name = XmlManager.pet.children().(@id == this.tid).attribute("name");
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
         return XmlManager.pet.children().(@id == id).attribute("name");
      }
   }
}

