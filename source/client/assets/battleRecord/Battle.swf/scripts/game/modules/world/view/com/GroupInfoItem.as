package game.modules.world.view.com
{
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.ItemRender;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mmo.utils.AutoLoadBmp;
   
   public class GroupInfoItem extends ItemRender
   {
      
      private var lbl:Label;
      
      private var bg:UISkin;
      
      private var pic:AutoLoadBmp;
      
      public function GroupInfoItem()
      {
         super();
         this.buttonMode = true;
         this.bg = UIManager.getUISkin("image_bg");
         addChild(this.bg);
         this.bg.setSize(109,102);
         addChild(selectPane);
         this.lbl = new Label("",TextFormatLib.format_0xFFB932_12px);
         addChild(this.lbl);
         this.lbl.x = 50;
         this.lbl.mouseEnabled = false;
         this.pic = new AutoLoadBmp();
         addChild(this.pic);
      }
      
      override public function setData(param1:Object, param2:Array = null) : void
      {
         var data:Object = param1;
         var expitemsArr:Array = param2;
         super.data = data;
         this.lbl.text = XmlManager.campXml.elements().(@id == data.id).@name;
         this.lbl.x = this.bg.width - this.lbl.width >> 1;
         this.pic.setUrl(this.getUrl(data.id),function():void
         {
            pic.x = bg.width - pic.width >> 1;
            pic.y = (bg.height - 20 - pic.height) / 2 + 20 >> 0;
         });
      }
      
      public function getUrl(param1:int) : String
      {
         if(param1 == 9999)
         {
            param1 = 4;
         }
         return "bitmaps/group/" + param1 + ".png";
      }
   }
}

