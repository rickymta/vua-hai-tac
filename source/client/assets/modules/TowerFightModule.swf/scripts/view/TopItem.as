package view
{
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
   
   public class TopItem extends UISprite
   {
      
      public var rankSkin:UISkin;
      
      public var tenRankSkin:UISkin;
      
      public var hunRankSkin:UISkin;
      
      public var num:Label;
      
      public var heroHead:Icon;
      
      public var uname:Label;
      
      public var grade:Label;
      
      public var smallGrade:Label;
      
      public var cen:Label;
      
      public function TopItem()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("board_bg");
         _loc1_.setSize(190,64);
         _loc1_.x = 2;
         addChild(_loc1_);
         this.heroHead = new Icon();
         this.heroHead.setData(UrlManager.getHeroUrl(HeroDataUtil.indexHeroSmallHeadImgByString("10001")));
         this.heroHead.x = 28;
         this.heroHead.y = 8;
         addChild(this.heroHead);
         this.uname = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.uname.x = 80;
         this.uname.y = this.heroHead.y + 5;
         this.uname.width = 70;
         this.uname.autoSize = "center";
         addChild(this.uname);
         this.grade = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.grade.x = 150;
         this.grade.y = this.uname.y;
         addChild(this.grade);
         var _loc2_:UISkin = UIManager.getUISkin("split_line2");
         _loc2_.x = 80;
         _loc2_.y = this.grade.y + this.grade.height + 18;
         _loc2_.width = 115;
         addChild(_loc2_);
         this.smallGrade = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.smallGrade.x = 70;
         this.smallGrade.y = _loc2_.y + 2;
         this.smallGrade.width = 72;
         this.smallGrade.autoSize = "center";
         addChild(this.smallGrade);
         this.cen = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.cen.x = 155;
         this.cen.y = this.smallGrade.y;
         addChild(this.cen);
      }
      
      public function setData(param1:Object, param2:int) : void
      {
         var _loc3_:int = param2 % 10;
         this.setRank(_loc3_);
         switch(Math.floor(param2 / 10))
         {
            case 1:
               this.tenRankSkin = UIManager.getUISkin("tower_num1");
               this.tenRankSkin.y = 20;
               addChild(this.tenRankSkin);
               break;
            case 2:
               this.tenRankSkin = UIManager.getUISkin("tower_num2");
               this.tenRankSkin.y = 20;
               addChild(this.tenRankSkin);
               break;
            case 3:
               this.tenRankSkin = UIManager.getUISkin("tower_num3");
               this.tenRankSkin.y = 20;
               addChild(this.tenRankSkin);
               break;
            case 4:
               this.tenRankSkin = UIManager.getUISkin("tower_num4");
               this.tenRankSkin.y = 20;
               addChild(this.tenRankSkin);
               break;
            case 5:
               this.tenRankSkin = UIManager.getUISkin("tower_num5");
               this.tenRankSkin.y = 20;
               addChild(this.tenRankSkin);
               break;
            case 6:
               this.tenRankSkin = UIManager.getUISkin("tower_num6");
               this.tenRankSkin.y = 20;
               addChild(this.tenRankSkin);
               break;
            case 7:
               this.tenRankSkin = UIManager.getUISkin("tower_num7");
               this.tenRankSkin.y = 20;
               addChild(this.tenRankSkin);
               break;
            case 8:
               this.tenRankSkin = UIManager.getUISkin("tower_num8");
               this.tenRankSkin.y = 20;
               addChild(this.tenRankSkin);
               break;
            case 9:
               this.tenRankSkin = UIManager.getUISkin("tower_num9");
               this.tenRankSkin.y = 20;
               addChild(this.tenRankSkin);
               break;
            case 10:
               this.hunRankSkin = UIManager.getUISkin("tower_num1");
               this.hunRankSkin.y = 20;
               addChild(this.hunRankSkin);
               this.tenRankSkin = UIManager.getUISkin("tower_num0");
               this.tenRankSkin.x = 6;
               this.tenRankSkin.y = 20;
               addChild(this.tenRankSkin);
               this.rankSkin = UIManager.getUISkin("tower_num0");
               this.rankSkin.x = 16;
               this.rankSkin.y = 20;
               addChild(this.rankSkin);
         }
         var _loc4_:int = int(RolesManager.instance.getUserHeroTID(param1.id));
         var _loc5_:String = HeroDataUtil.indexHeroSmallHeadImgBytid(_loc4_);
         var _loc6_:String = HeroDataUtil.indexHeroSmallHeadImgBytid(_loc4_);
         var _loc7_:String = UrlManager.getHeroUrl(_loc5_);
         this.heroHead.setData(_loc7_);
         this.uname.text = param1.name;
         this.grade.text = "Lv." + param1.level;
         this.smallGrade.text = param1.bigLevelName;
         this.cen.text = param1.levelName;
      }
      
      public function setRank(param1:int) : void
      {
         switch(param1)
         {
            case 0:
               this.rankSkin = UIManager.getUISkin("tower_num0");
               this.rankSkin.x = 10;
               this.rankSkin.y = 20;
               addChild(this.rankSkin);
               break;
            case 1:
               this.rankSkin = UIManager.getUISkin("tower_num1");
               this.rankSkin.x = 10;
               this.rankSkin.y = 20;
               addChild(this.rankSkin);
               break;
            case 2:
               this.rankSkin = UIManager.getUISkin("tower_num2");
               this.rankSkin.x = 10;
               this.rankSkin.y = 20;
               addChild(this.rankSkin);
               break;
            case 3:
               this.rankSkin = UIManager.getUISkin("tower_num3");
               this.rankSkin.x = 10;
               this.rankSkin.y = 20;
               addChild(this.rankSkin);
               break;
            case 4:
               this.rankSkin = UIManager.getUISkin("tower_num4");
               this.rankSkin.x = 10;
               this.rankSkin.y = 20;
               addChild(this.rankSkin);
               break;
            case 5:
               this.rankSkin = UIManager.getUISkin("tower_num5");
               this.rankSkin.x = 10;
               this.rankSkin.y = 20;
               addChild(this.rankSkin);
               break;
            case 6:
               this.rankSkin = UIManager.getUISkin("tower_num6");
               this.rankSkin.x = 10;
               this.rankSkin.y = 20;
               addChild(this.rankSkin);
               break;
            case 7:
               this.rankSkin = UIManager.getUISkin("tower_num7");
               this.rankSkin.x = 10;
               this.rankSkin.y = 20;
               addChild(this.rankSkin);
               break;
            case 8:
               this.rankSkin = UIManager.getUISkin("tower_num8");
               this.rankSkin.x = 10;
               this.rankSkin.y = 20;
               addChild(this.rankSkin);
               break;
            case 9:
               this.rankSkin = UIManager.getUISkin("tower_num9");
               this.rankSkin.x = 10;
               this.rankSkin.y = 20;
               addChild(this.rankSkin);
         }
      }
   }
}

