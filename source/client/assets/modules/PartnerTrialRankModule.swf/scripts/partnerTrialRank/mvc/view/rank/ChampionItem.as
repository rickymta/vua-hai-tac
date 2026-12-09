package partnerTrialRank.mvc.view.rank
{
   import flash.text.TextFieldAutoSize;
   import game.data.group.HeroDataUtil;
   import game.data.user.RolesManager;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import partnerTrialRank.mvc.proxy.data.TrialRankVO;
   import util.Globalization;
   
   public class ChampionItem extends UISprite
   {
      
      public var winer:UISkin;
      
      public var icon:Icon;
      
      public var uname:Label;
      
      public var level:Label;
      
      public var star:Label;
      
      public var pass:Label;
      
      public function ChampionItem()
      {
         super();
         this.winer = UIManager.getUISkin("tower_Win");
         this.winer.y = 0;
         addChild(this.winer);
         var _loc1_:UISkin = UIManager.getUISkin("text_bg");
         _loc1_.x = 0;
         _loc1_.y = this.winer.y + this.winer.height;
         _loc1_.width = 176;
         _loc1_.height = 40;
         addChild(_loc1_);
         this.winer.x = (_loc1_.width - this.winer.width) * 0.5;
         this.icon = new Icon();
         this.icon.x = this.winer.x + 18;
         this.icon.y = this.winer.y + 50;
         addChild(this.icon);
         this.uname = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.uname.autoSize = TextFieldAutoSize.CENTER;
         this.uname.x = this.winer.x + 10;
         this.uname.y = this.winer.y + 119;
         this.uname.width = 90;
         addChild(this.uname);
         this.level = new Label("",TextFormatLib.format_0xFF0000_12px,[FilterLib.glow_0x272727]);
         this.level.x = _loc1_.x + 10;
         this.level.y = _loc1_.y + 12;
         addChild(this.level);
         this.star = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.star.x = this.level.x + 65;
         this.star.y = this.level.y;
         addChild(this.star);
         this.pass = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.pass.x = this.star.x + 54;
         this.pass.y = this.level.y;
         addChild(this.pass);
      }
      
      public function setData(param1:TrialRankVO) : void
      {
         this.clearData();
         if(!param1)
         {
            return;
         }
         var _loc2_:int = int(RolesManager.instance.getUserHeroTID(param1.utid));
         var _loc3_:String = HeroDataUtil.indexHeroBigHeadImgBytid(_loc2_);
         var _loc4_:String = UrlManager.getHeroUrl(_loc3_);
         this.icon.setData(_loc4_);
         this.uname.text = "" + param1.name;
         this.level.text = "Lv." + param1.level;
         this.star.text = StringUtil.substitute(Globalization.getString("partnerTrialRank.5"),param1.star);
         this.pass.text = StringUtil.substitute(Globalization.getString("partnerTrialRank.6"),param1.max_pass);
      }
      
      public function clearData() : void
      {
         this.icon.clear();
         this.name = "";
         this.uname.text = "";
         this.level.text = "";
         this.star.text = "";
         this.pass.text = "";
      }
   }
}

