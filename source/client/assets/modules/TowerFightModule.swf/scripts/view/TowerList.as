package view
{
   import game.data.group.HeroDataUtil;
   import game.data.user.RolesManager;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.mvc.AppFacade;
   import mediator.TopListMediator;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigator;
   import util.Globalization;
   
   public class TowerList extends UISprite
   {
      
      public var bg:UISkin;
      
      public var winer:UISkin;
      
      public var icon:Icon;
      
      public var uname:Label;
      
      public var grade:Label;
      
      public var smallName:Label;
      
      public var ceng:Label;
      
      public var heroList:UIBox;
      
      public var pageNavigator_btn:PageNavigator;
      
      public var myRank:Label;
      
      public function TowerList()
      {
         super();
         this.bg = UIManager.getUISkin("win_guide");
         this.bg.setSize(220,490);
         addChild(this.bg);
         var _loc1_:Label = new Label(Globalization.getString("towerfight.41"),TextFormatLib.format_0xfff5ce_14px,[FilterLib.glow_0x272727]);
         _loc1_.x = 50;
         addChild(_loc1_);
         this.winer = UIManager.getUISkin("tower_Win");
         this.winer.x = 50;
         this.winer.y = 25;
         addChild(this.winer);
         this.icon = new Icon();
         this.icon.x = this.winer.x + 20;
         this.icon.y = this.winer.y + 50;
         addChild(this.icon);
         this.uname = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.uname.x = this.winer.x + 10;
         this.uname.y = 142;
         this.uname.width = 90;
         this.uname.autoSize = "center";
         addChild(this.uname);
         var _loc2_:UISkin = UIManager.getUISkin("text_bg");
         _loc2_.x = 12;
         _loc2_.y = this.uname.y + 35;
         _loc2_.width = 175;
         _loc2_.height = 40;
         addChild(_loc2_);
         this.grade = new Label("",TextFormatLib.format_0xFF0000_12px,[FilterLib.glow_0x272727]);
         this.grade.x = 20;
         this.grade.y = this.uname.y + 43;
         addChild(this.grade);
         this.smallName = new Label("",TextFormatLib.format_0xFF0000_12px_s,[FilterLib.glow_0x272727]);
         this.smallName.x = this.grade.x + this.grade.width + 45;
         this.smallName.y = this.grade.y;
         this.smallName.width = 80;
         this.smallName.autoSize = "center";
         addChild(this.smallName);
         this.ceng = new Label("",TextFormatLib.format_0xFF0000_12px_s,[FilterLib.glow_0x272727]);
         this.ceng.x = 160;
         this.ceng.y = this.smallName.y;
         addChild(this.ceng);
         var _loc3_:UISkin = UIManager.getUISkin("group_bg");
         _loc3_.setSize(205,245);
         _loc3_.x = 7;
         _loc3_.y = 220;
         addChild(_loc3_);
         this.heroList = new UIBox();
         this.heroList.x = 12;
         this.heroList.y = 226;
         this.heroList.topSpace = 0;
         this.heroList.leftSpace = 0;
         this.heroList.lineMaxChildrenNumber = 1;
         this.heroList.rowMaxChildrenNumber = 3;
         this.heroList.rowSpace = 2;
         addChild(this.heroList);
         this.pageNavigator_btn = new PageNavigator();
         this.pageNavigator_btn.init(1,1);
         this.pageNavigator_btn.x = 50;
         this.pageNavigator_btn.y = _loc3_.y + _loc3_.height - 30;
         addChild(this.pageNavigator_btn);
         var _loc4_:Label = new Label(Globalization.getString("towerfight.42"),TextFormatLib.format_0xFFB932_12px_songti,[FilterLib.glow_0x272727]);
         _loc4_.x = 45;
         _loc4_.y = this.pageNavigator_btn.y + 30;
         addChild(_loc4_);
         this.myRank = new Label("",TextFormatLib.green_12px,[FilterLib.glow_0x272727]);
         this.myRank.x = _loc4_.x + _loc4_.width + 10;
         this.myRank.y = _loc4_.y;
         addChild(this.myRank);
         AppFacade.instance.registerMediator(new TopListMediator(this));
      }
      
      public function showData(param1:Object) : void
      {
         var _loc2_:int = int(RolesManager.instance.getUserHeroTID(param1.id));
         var _loc3_:String = HeroDataUtil.indexHeroBigHeadImgBytid(_loc2_);
         var _loc4_:String = UrlManager.getHeroUrl(_loc3_);
         this.icon.setData(_loc4_);
         this.uname.text = param1.name;
         this.grade.text = "Lv." + param1.level;
         this.smallName.text = param1.bigLevelName;
         this.ceng.text = param1.levelName;
      }
   }
}

