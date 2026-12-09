package ChallengeGuild.view
{
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class ChallengeGuildArmsItem extends UISprite
   {
      
      public var rondaText:Label;
      
      public var contentText:Label;
      
      private var ui:UISkin;
      
      public function ChallengeGuildArmsItem()
      {
         super();
         this.rondaText = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.rondaText.width = 150;
         this.rondaText.autoSize = "center";
         this.addChild(this.rondaText);
         this.contentText = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.contentText.x = 150;
         this.contentText.width = 242;
         this.contentText.autoSize = "center";
         this.addChild(this.contentText);
         this.ui = UIManager.getUISkin("splite_small_hor");
         this.ui.y = 15 + this.rondaText.height;
         this.ui.width = 389;
         this.addChild(this.ui);
      }
      
      public function setData(param1:Object, param2:String) : void
      {
         var _loc3_:String = param1.guildName;
         var _loc4_:int = int(param1.state);
         if(param1.hasOwnProperty("cheer_info") && Boolean(param1.cheer_info))
         {
            _loc3_ = param1.cheer_info.team_name;
            _loc4_ = int(param1.cheer_info.state);
         }
         if(int(param2) == 6)
         {
            this.rondaText.text = StringUtil.substitute(Globalization.getString("ChallageGuildMatch.1"),this.conVert(param2));
            if(_loc4_ == 0)
            {
               this.contentText.text = StringUtil.substitute(Globalization.getString("ChallageGuildMatch.2"),_loc3_);
            }
            else if(_loc4_ == 1)
            {
               this.contentText.text = StringUtil.substitute(Globalization.getString("ChallageGuildMatch.3"),_loc3_);
            }
            else
            {
               this.contentText.text = StringUtil.substitute(Globalization.getString("ChallageGuildMatch.4"),_loc3_);
            }
         }
         else
         {
            this.rondaText.text = StringUtil.substitute(Globalization.getString("ChallageGuildMatch.1"),this.conVert(param2));
            if(_loc4_ == 0)
            {
               this.contentText.text = StringUtil.substitute(Globalization.getString("ChallageGuildMatch.2"),_loc3_);
            }
            else if(_loc4_ == 1)
            {
               this.contentText.text = StringUtil.substitute(Globalization.getString("ChallageGuildMatch.5"),_loc3_);
            }
            else
            {
               this.contentText.text = StringUtil.substitute(Globalization.getString("ChallageGuildMatch.6"),_loc3_);
            }
         }
      }
      
      private function setTeamData(param1:Object, param2:String) : void
      {
         this.rondaText.text = StringUtil.substitute(Globalization.getString("ChallageGuildMatch.1"),this.conVert(param2));
      }
      
      public function conVert(param1:String) : String
      {
         var _loc2_:String = null;
         switch(param1)
         {
            case "3":
               _loc2_ = "1/8";
               break;
            case "4":
               _loc2_ = "1/4";
               break;
            case "5":
               _loc2_ = Globalization.getString("matchRule.20");
               break;
            case "6":
               _loc2_ = Globalization.getString("matchRule.21");
         }
         return _loc2_;
      }
   }
}

