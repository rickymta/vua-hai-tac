package game.modules.world.view.com
{
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.modules.world.utils.WordMapUtil;
   import mmo.ui.control.ItemRender;
   import mmo.ui.control.UISkin;
   import mmo.utils.AutoLoadBmp;
   
   public class PortInfoItem extends ItemRender
   {
      
      private var autoBmp:AutoLoadBmp;
      
      private var portId:int;
      
      private var bg:UISkin = UIManager.getUISkin("icon_bg");
      
      public function PortInfoItem()
      {
         addChild(this.bg);
         this.bg.setSize(70,70);
         this.autoBmp = new AutoLoadBmp();
         addChild(this.autoBmp);
         this.autoBmp.x = 2;
         this.autoBmp.y = 2;
         super();
      }
      
      public function getdata() : Object
      {
         return this.portId;
      }
      
      override public function setData(param1:Object, param2:Array = null) : void
      {
         this.portId = int(param1);
         this.autoBmp.setUrl(UrlManager.getHarBourTile(WordMapUtil.getSeaPortItem(this.portId).@iconId));
      }
   }
}

