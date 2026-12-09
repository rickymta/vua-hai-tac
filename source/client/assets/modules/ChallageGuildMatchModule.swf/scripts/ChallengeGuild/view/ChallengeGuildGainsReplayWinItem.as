package ChallengeGuild.view
{
   import game.manager.UIManager;
   import mmo.ext.color.ColorLib;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class ChallengeGuildGainsReplayWinItem extends UISprite
   {
      
      public var winName:Label;
      
      public var winNum:Label;
      
      public function ChallengeGuildGainsReplayWinItem()
      {
         super();
         this.winName = new Label("",TextFormatLib.format_0xFFB932_12px_songti,[FilterLib.glow_0x272727]);
         this.winName.x = 14;
         this.addChild(this.winName);
         this.winNum = new Label("",TextFormatLib.format_0xFFB932_12px_songti,[FilterLib.glow_0x272727]);
         this.winNum.x = 100;
         this.addChild(this.winNum);
         var _loc1_:UISkin = UIManager.getUISkin("splite_small_hor");
         _loc1_.x = 3;
         _loc1_.y = 20;
         _loc1_.visible = false;
         _loc1_.width = 143;
         this.addChild(_loc1_);
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:String = this.parseColor(this.getQualityColor(param1.num));
         this.winName.htmlText = param1.name;
         this.winNum.htmlText = StringUtil.substitute(Globalization.getString("ChallageGuildMatch.22"),param1.num,_loc2_);
      }
      
      public function parseColor(param1:uint) : String
      {
         return "#" + param1.toString(16);
      }
      
      public function getQualityColor(param1:int) : uint
      {
         switch(param1)
         {
            case 1:
               return ColorLib.white;
            case 2:
               return 45056;
            case 3:
               return 43263;
            case 4:
               return ColorLib.orange;
            case 5:
               return 12255232;
            case 6:
               return 16515327;
            case 7:
               return 16739584;
            default:
               return 16739584;
         }
      }
   }
}

