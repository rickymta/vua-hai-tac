package game.modules.user.view.HeroInfoBoard
{
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import game.data.MainData;
   import game.data.group.HeroDataUtil;
   import game.data.group.HeroDetailData;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class HeroInfoPanelReBirthLevelInfo extends UISprite
   {
      
      public var tile:Label;
      
      public var level:Label;
      
      private var tileBack:UISkin;
      
      private var levelBack:UISkin;
      
      private var zhuanzhengTip:Label;
      
      private var zhuangshengButton:Button;
      
      private var _heroid:uint;
      
      public function HeroInfoPanelReBirthLevelInfo()
      {
         var _loc1_:TextFormat = null;
         super();
         if(!this.tileBack)
         {
            this.tileBack = UIManager.getUISkin("descBorder");
         }
         if(!this.tileBack.parent)
         {
            this.addChild(this.tileBack);
         }
         this.tileBack.width = 61;
         this.tileBack.height = 18;
         this.tileBack.x = 48;
         this.tileBack.y = 52;
         if(!this.levelBack)
         {
            this.levelBack = UIManager.getUISkin("descBorder");
         }
         if(!this.levelBack.parent)
         {
            this.addChild(this.levelBack);
         }
         this.levelBack.width = 82;
         this.levelBack.height = 18;
         this.levelBack.x = this.tileBack.x + this.tileBack.width;
         this.levelBack.y = this.tileBack.y;
         if(!this.tile)
         {
            this.tile = new Label(Globalization.getString("hero.73"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         }
         if(!this.tile.parent)
         {
            this.addChild(this.tile);
         }
         this.tile.x = this.tileBack.x + 3;
         this.tile.y = this.tileBack.y;
         if(!this.level)
         {
            _loc1_ = new TextFormat("宋体",12,16774606);
            _loc1_.align = "center";
            this.level = new Label("",_loc1_,[FilterLib.glow_0x272727],false);
         }
         if(!this.level.parent)
         {
            this.addChild(this.level);
         }
         this.level.width = this.levelBack.width;
         this.level.height = 20;
         this.level.x = this.levelBack.x;
         this.level.y = this.levelBack.y;
         this.zhuanzhengTip = new Label(Globalization.getString("hero.74"),TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.addChild(this.zhuanzhengTip);
         this.zhuangshengButton = new Button(Globalization.getString("trainHero.21"),TextFormatLib.format_0xFFB932_12px,58,UIManager.getMultiUISkin("btn_topMenu"));
         this.zhuangshengButton.textLabel.filters = [FilterLib.glow_0x272727];
         this.zhuangshengButton.addEventListener(MouseEvent.CLICK,this.onZhuanShengClick);
         this.addChild(this.zhuangshengButton);
         this.zhuangshengButton.x = 253;
         this.zhuangshengButton.y = 50;
         this.zhuanzhengTip.x = 42;
         this.zhuanzhengTip.y = 28;
      }
      
      protected function onZhuanShengClick(param1:MouseEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CS_HERO_REBIRTH,this.heroid);
      }
      
      public function get heroid() : uint
      {
         return this._heroid;
      }
      
      public function set heroid(param1:uint) : void
      {
         this._heroid = param1;
         var _loc2_:HeroDetailData = MainData.getInstance().groupData.indexHeroByid(this._heroid);
         if(_loc2_)
         {
            this.level.text = HeroDataUtil.getReBirthBaseLevel(_loc2_.rebirthNum + 1).toString();
         }
      }
   }
}

