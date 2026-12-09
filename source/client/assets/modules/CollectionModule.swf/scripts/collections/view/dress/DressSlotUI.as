package collections.view.dress
{
   import collections.view.*;
   import collections.view.preview.DressPreview;
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
   import game.items.framework.interfaces.IBasicInterface;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import mmo.ui.control.customTooltip.CustomToolTipManager;
   import mmo.ui.control.customTooltip.HeroNameToolTip;
   import mmo.ui.control.customTooltip.IToolTipAble;
   import util.HTMLForTextField;
   
   public class DressSlotUI extends SlotUI implements IToolTipAble
   {
      
      public function DressSlotUI()
      {
         super();
         this.previewClazz = DressPreview;
      }
      
      override public function setData(id:uint) : void
      {
         this.tid = id;
         this.imgURL = UrlManager.getItemImgUrl(XmlManager.itemsConf.children().item.(@id == this.tid).attribute("itemSmall"));
         loadImage(imgURL);
         CustomToolTipManager.instance.add(this);
      }
      
      public function get toolTipData() : Object
      {
         var name:String = null;
         name = XmlManager.itemsConf.children().item.(@id == this.tid).attribute("name");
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
         var item:IBasicInterface = ItemManager.getInstance().getItemTemplate(id.toString());
         return HTMLForTextField.getFontTag(item.name,ItemQualityInfo.getQualityColor(item.quality),12);
      }
   }
}

