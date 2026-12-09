package partnerTrialRank.mvc.view.rank
{
   import flash.display.BitmapData;
   import flash.geom.Point;
   import flash.geom.Rectangle;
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
   
   public class RankItem extends UISprite
   {
      
      public var rankImg:UISkin;
      
      public var icon:Icon;
      
      public var uname:Label;
      
      public var level:Label;
      
      public var star:Label;
      
      public var pass:Label;
      
      public function RankItem()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("board_bg");
         _loc1_.setSize(190,64);
         addChild(_loc1_);
         this.rankImg = UIManager.getUISkin("tower_num0");
         this.rankImg.y = 24;
         addChild(this.rankImg);
         this.icon = new Icon();
         this.icon.x = 20;
         this.icon.y = 8;
         addChild(this.icon);
         this.uname = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.uname.autoSize = TextFieldAutoSize.CENTER;
         this.uname.x = 68;
         this.uname.y = this.icon.y + 5;
         this.uname.width = 80;
         addChild(this.uname);
         this.level = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.level.x = 144;
         this.level.y = this.uname.y;
         addChild(this.level);
         var _loc2_:UISkin = UIManager.getUISkin("split_line2");
         _loc2_.x = 70;
         _loc2_.y = 35;
         _loc2_.width = 120;
         addChild(_loc2_);
         this.star = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.star.autoSize = TextFieldAutoSize.CENTER;
         this.star.x = 68;
         this.star.y = _loc2_.y + 4;
         this.star.width = 80;
         addChild(this.star);
         this.pass = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.pass.x = 144;
         this.pass.y = this.star.y;
         addChild(this.pass);
      }
      
      public function setData(param1:TrialRankVO) : void
      {
         this.clearData();
         if(!param1)
         {
            return;
         }
         this.setRank(param1.rank);
         var _loc2_:int = int(RolesManager.instance.getUserHeroTID(param1.utid));
         var _loc3_:String = HeroDataUtil.indexHeroSmallHeadImgBytid(_loc2_);
         var _loc4_:String = UrlManager.getHeroUrl(_loc3_);
         this.icon.setData(_loc4_);
         this.uname.text = "" + param1.name;
         this.level.text = "Lv." + param1.level;
         this.star.text = StringUtil.substitute(Globalization.getString("partnerTrialRank.5"),param1.star);
         this.pass.text = StringUtil.substitute(Globalization.getString("partnerTrialRank.6"),param1.max_pass);
      }
      
      public function clearData() : void
      {
         this.rankImg.bitmapData && this.rankImg.bitmapData.dispose();
         this.rankImg.bitmapData = null;
         this.icon.clear();
         this.name = "";
         this.uname.text = "";
         this.level.text = "";
         this.star.text = "";
         this.pass.text = "";
      }
      
      private function setRank(param1:int) : void
      {
         var _loc4_:UISkin = null;
         var _loc2_:Array = this.getNumList(param1);
         this.rankImg.bitmapData = new BitmapData(10 * (_loc2_.length - 1) + 19,23,true,0);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc4_ = UIManager.getUISkin("tower_num" + _loc2_[_loc3_]);
            this.rankImg.bitmapData.copyPixels(_loc4_.bitmapData,new Rectangle(0,0,_loc4_.bitmapData.width,_loc4_.bitmapData.height),new Point(_loc3_ * 10,0));
            _loc3_++;
         }
         this.rankImg.x = 22 - this.rankImg.width;
      }
      
      private function getNumList(param1:int) : Array
      {
         var _loc2_:Array = [];
         do
         {
            _loc2_.unshift(param1 % 10);
            param1 /= 10;
         }
         while(param1 > 0);
         return _loc2_;
      }
   }
}

