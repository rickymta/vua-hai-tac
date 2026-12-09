package collections.view.hero
{
   import collections.view.*;
   import collections.view.preview.HeroPreview;
   import game.data.group.HeroDataUtil;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import mmo.ui.control.customTooltip.CustomToolTipManager;
   import mmo.ui.control.customTooltip.HeroNameToolTip;
   import mmo.ui.control.customTooltip.IToolTipAble;
   import util.HTMLForTextField;
   
   public class HeroSlotUI extends SlotUI implements IToolTipAble
   {
      
      public function HeroSlotUI()
      {
         super();
         this.previewClazz = HeroPreview;
      }
      
      override public function setData(id:uint) : void
      {
         this.tid = id;
         this.imgURL = HeroDataUtil.indexHeroSmallHeadImgBytid(tid);
         this.imgURL = UrlManager.getHeroUrl(this.imgURL);
         loadImage(imgURL);
         CustomToolTipManager.instance.add(this);
      }
      
      public function get toolTipData() : Object
      {
         var name:String = null;
         name = XmlManager.heroTemplete.children().(@htid == this.tid).attribute("name");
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
         return HTMLForTextField.getFontTag(XmlManager.heroTemplete.children().(@htid == id).attribute("name"),HeroDataUtil.indexHeroNameColor(id),12);
      }
   }
}

