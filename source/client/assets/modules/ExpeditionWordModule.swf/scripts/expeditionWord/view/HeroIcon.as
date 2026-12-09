package expeditionWord.view
{
   import game.data.group.HeroDataUtil;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.progressBar.ProgressBar;
   import util.Globalization;
   
   public class HeroIcon extends UISprite
   {
      
      private var heroIcon:Icon;
      
      private var lifeBar:ProgressBar;
      
      private var nuqiBar:ProgressBar;
      
      public var selectbg:UISkin;
      
      public var heroId:int;
      
      private var lifelbl:Label;
      
      private var nuqilbl:Label;
      
      public function HeroIcon()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("train_bg");
         _loc1_.x = 7;
         _loc1_.y = 8;
         _loc1_.setSize(181,64);
         addChild(_loc1_);
         this.selectbg = UIManager.getUISkin("selected_general");
         this.selectbg.setSize(192,71);
         this.selectbg.x = 3;
         this.selectbg.y = 4;
         this.selectbg.visible = false;
         addChild(this.selectbg);
         var _loc2_:UISkin = UIManager.getUISkin("formation_bg");
         _loc2_.x = 10;
         _loc2_.y = 15;
         addChild(_loc2_);
         this.heroIcon = new Icon();
         this.heroIcon.x = 10;
         this.heroIcon.y = 15;
         addChild(this.heroIcon);
         var _loc3_:UISkin = UIManager.getUISkin("pro_bg_battle");
         _loc3_.x = 63;
         _loc3_.y = 23;
         _loc3_.setSize(90,10);
         addChild(_loc3_);
         this.lifeBar = new ProgressBar(UIManager.getUISkin("pro_red"),UIManager.getUISkin("pro_gray"),85);
         this.lifeBar.x = 66;
         this.lifeBar.y = 26;
         addChild(this.lifeBar);
         var _loc4_:Label = new Label(Globalization.getString("expeditionWorld.41"),TextFormatLib.white_12px);
         _loc4_.x = 155;
         _loc4_.y = 20;
         addChild(_loc4_);
         this.lifelbl = new Label("",TextFormatLib.format_0xFFFFFF_9px);
         this.lifelbl.x = 61;
         this.lifelbl.y = 20;
         this.lifelbl.width = 90;
         this.lifelbl.autoSize = "center";
         addChild(this.lifelbl);
         var _loc5_:UISkin = UIManager.getUISkin("pro_bg_battle");
         _loc5_.x = 63;
         _loc5_.y = 47;
         _loc5_.setSize(90,10);
         addChild(_loc5_);
         this.nuqiBar = new ProgressBar(UIManager.getUISkin("pro_org"),UIManager.getUISkin("pro_gray"),85);
         this.nuqiBar.x = 66;
         this.nuqiBar.y = 50;
         addChild(this.nuqiBar);
         var _loc6_:Label = new Label(Globalization.getString("expeditionWorld.45"),TextFormatLib.white_12px);
         _loc6_.x = 155;
         _loc6_.y = 42;
         addChild(_loc6_);
         this.nuqilbl = new Label("",TextFormatLib.format_0xFFFFFF_9px);
         this.nuqilbl.x = 60;
         this.nuqilbl.y = 44;
         this.nuqilbl.width = 90;
         this.nuqilbl.autoSize = "center";
         addChild(this.nuqilbl);
      }
      
      public function setHeroData(param1:Object, param2:Boolean = false) : void
      {
         this.heroId = param1.hid;
         this.heroIcon.setData(UrlManager.getHeroUrl(HeroDataUtil.indexHeroSmallHeadImgBytid(param1.htid)));
         this.lifelbl.text = String(Math.floor(param1.currHp / param1.maxHp * 100)) + "%";
         this.nuqilbl.text = String(param1.currRage);
         this.lifeBar.updateProgressByVal(0,param1.maxHp);
         this.lifeBar.updateProgressByVal(param1.currHp,param1.maxHp,param2);
         this.nuqiBar.updateProgressByVal(param1.currRage,100);
      }
   }
}

