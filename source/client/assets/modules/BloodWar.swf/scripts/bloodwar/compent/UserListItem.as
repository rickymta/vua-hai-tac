package bloodwar.compent
{
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.text.TextFieldAutoSize;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.ItemRender;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class UserListItem extends ItemRender
   {
      
      private var iconParent:Sprite;
      
      private var nameUic:Label;
      
      private var lvUic:Label;
      
      private var floorUic:Label;
      
      private var starUic:Label;
      
      private var iconBg:UISkin;
      
      private var indexUic:Label;
      
      public function UserListItem()
      {
         var _loc1_:DisplayObject = null;
         super();
         addChild(_loc1_ = UIManager.getUISkin("board_bg"));
         (_loc1_ as UISkin).setSize(220,76);
         addChild(this.indexUic = new Label("",TextFormatLib.format_0xFFB932_12px));
         this.indexUic.x = 13;
         this.indexUic.y = 28;
         this.indexUic.autoSize = TextFieldAutoSize.CENTER;
         addChild(this.iconBg = UIManager.getUISkin("formation_bg"));
         this.iconBg.setSize(50,50);
         this.iconBg.x = 25;
         this.iconBg.y = 10;
         addChild(this.iconBg = UIManager.getUISkin("formation_bg"));
         this.iconBg.setSize(50,50);
         this.iconBg.x = 25;
         this.iconBg.y = 10;
         addChild(this.iconParent = new Sprite());
         this.iconParent.x = this.iconBg.x;
         this.iconParent.y = this.iconBg.y;
         addChild(this.nameUic = new Label("",TextFormatLib.format_0xFFB932_12px));
         addChild(this.lvUic = new Label("",TextFormatLib.format_0xFFB932_12px));
         this.nameUic.x = this.iconBg.x + 60;
         this.lvUic.x = this.nameUic.x + 80;
         this.nameUic.y = this.lvUic.y = 10;
         addChild(_loc1_ = UIManager.getUISkin("line2"));
         (_loc1_ as UISkin).setSize(140,2);
         _loc1_.x = this.nameUic.x - 3;
         _loc1_.y = this.nameUic.y + 25;
         addChild(this.floorUic = new Label("",TextFormatLib.format_0xFFB932_12px));
         addChild(this.starUic = new Label("",TextFormatLib.format_0xFFB932_12px));
         this.floorUic.x = this.nameUic.x;
         this.starUic.x = this.floorUic.x + 60;
         this.floorUic.y = this.starUic.y = 42;
      }
      
      override public function setData(param1:Object, param2:Array = null) : void
      {
         var htid:int = 0;
         var imgUrl:String = null;
         var headerImg:Icon = null;
         var data:Object = param1;
         var expitemsArr:Array = param2;
         super.setData(data,expitemsArr);
         htid = int(XmlManager.roleConf.role.(@id == data.utid)[0].@htid);
         imgUrl = String(XmlManager.heroTemplete.heroes.(@htid == htid)[0].@headId);
         while(this.iconParent.numChildren != 0)
         {
            this.iconParent.removeChildAt(0);
         }
         headerImg = new Icon();
         headerImg.setData(UrlManager.getHeroUrl(imgUrl));
         this.iconParent.addChild(headerImg);
         this.indexUic.text = data.index;
         this.nameUic.text = data.uname;
         this.lvUic.text = StringUtil.substitute(Globalization.getString("bloodwar.03"),data.level);
         this.floorUic.htmlText = StringUtil.substitute(Globalization.getString("bloodwar.04b"),data.max_lv);
         this.starUic.htmlText = StringUtil.substitute(Globalization.getString("bloodwar.05b"),data.max_star);
      }
   }
}

