package chat.mvc.view
{
   import flash.display.Sprite;
   import flash.text.TextFieldAutoSize;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.ItemRender;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   
   public class TownTeamFightUserItem extends ItemRender
   {
      
      private var nameParent:Sprite;
      
      private var iconParent:Sprite;
      
      public function TownTeamFightUserItem()
      {
         super();
         this.iconParent = addChild(new Sprite()) as Sprite;
         this.nameParent = addChild(new Sprite()) as Sprite;
         this.nameParent.x = 20;
      }
      
      override public function setData(param1:Object, param2:Array = null) : void
      {
         var sex:int = 0;
         var iconKey:String = null;
         var nameLabel:Label = null;
         var data:Object = param1;
         var expitemsArr:Array = param2;
         super.setData(data,expitemsArr);
         while(this.iconParent.numChildren != 0)
         {
            this.iconParent.removeChildAt(0);
         }
         sex = int(XmlManager.roleConf.role.(@htid == data.htid)[0].@sex);
         iconKey = sex == 1 ? "boy" : "girl";
         data.captain && (iconKey = "leader");
         this.iconParent.addChild(UIManager.getUISkin(iconKey));
         while(this.nameParent.numChildren != 0)
         {
            this.nameParent.removeChildAt(0);
         }
         nameLabel = new Label("",TextFormatLib.format_verdana_0xffed89_12px);
         nameLabel.autoSize = TextFieldAutoSize.CENTER;
         nameLabel.x = 50;
         nameLabel.text = StringUtil.substitute("Lv.{0} {1}",data.level,data.uname);
         this.nameParent.addChild(nameLabel);
      }
   }
}

