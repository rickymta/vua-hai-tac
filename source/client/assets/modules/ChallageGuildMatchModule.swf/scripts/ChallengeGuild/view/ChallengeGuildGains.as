package ChallengeGuild.view
{
   import ChallengeGuild.mediator.ChallengeGuildGainsMediator;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class ChallengeGuildGains extends PopUpWindow
   {
      
      public var sp:UISprite;
      
      public var outDesc:Label;
      
      public var outDesc1:Label;
      
      public function ChallengeGuildGains()
      {
         super(515,347);
         this.isLive = false;
         var _loc1_:UISkin = UIManager.getUISkin("massWiner");
         _loc1_.x = 160;
         _loc1_.y = -25;
         this.addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("symbol");
         _loc2_.x = 230;
         _loc2_.y = -25;
         this.addChild(_loc2_);
         var _loc3_:UISkin = UIManager.getUISkin("massLoser");
         _loc3_.x = 300;
         _loc3_.y = -25;
         this.addChild(_loc3_);
         var _loc4_:UISkin = UIManager.getUISkin("intro_small_bg");
         _loc4_.x = 10;
         _loc4_.y = 31;
         _loc4_.setSize(490,230);
         addChild(_loc4_);
         var _loc5_:UISkin = UIManager.getUISkin("text_bg_2");
         _loc5_.x = 50;
         _loc5_.y = 275;
         _loc5_.setSize(400,50);
         addChild(_loc5_);
         var _loc6_:Label = new Label(Globalization.getString("matchRule.22"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc6_.x = 10;
         _loc6_.y = 36;
         _loc6_.width = 110;
         _loc6_.autoSize = "center";
         addChild(_loc6_);
         var _loc7_:UISkin = UIManager.getUISkin("split_vertical_short");
         _loc7_.x = 120;
         _loc7_.y = 36;
         addChild(_loc7_);
         var _loc8_:Label = new Label(Globalization.getString("ChallageGuildMatch.39"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc8_.x = 120;
         _loc8_.y = 36;
         _loc8_.width = 90;
         _loc8_.autoSize = "center";
         addChild(_loc8_);
         var _loc9_:UISkin = UIManager.getUISkin("split_vertical_short");
         _loc9_.x = 210;
         _loc9_.y = 36;
         addChild(_loc9_);
         var _loc10_:Label = new Label(Globalization.getString("matchRule.26"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc10_.x = 210;
         _loc10_.y = 36;
         _loc10_.width = 110;
         _loc10_.autoSize = "center";
         addChild(_loc10_);
         var _loc11_:UISkin = UIManager.getUISkin("split_vertical_short");
         _loc11_.x = 320;
         _loc11_.y = 36;
         addChild(_loc11_);
         var _loc12_:Label = new Label(Globalization.getString("ChallageGuildMatch.7"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc12_.x = 320;
         _loc12_.y = 36;
         _loc12_.width = 60;
         _loc12_.autoSize = "center";
         addChild(_loc12_);
         var _loc13_:UISkin = UIManager.getUISkin("split_vertical_short");
         _loc13_.x = 380;
         _loc13_.y = 36;
         addChild(_loc13_);
         var _loc14_:Label = new Label(Globalization.getString("matchRule.25"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc14_.x = 380;
         _loc14_.y = 36;
         _loc14_.width = 90;
         _loc14_.autoSize = "center";
         addChild(_loc14_);
         var _loc15_:UISkin = UIManager.getUISkin("split_vertical_short");
         _loc15_.x = 470;
         _loc15_.y = 36;
         addChild(_loc15_);
         --_loc7_.x;
         _loc16_.y = _loc7_.y + _loc7_.height + 1;
         _loc16_.height = 196;
         addChild(_loc16_);
         --_loc9_.x;
         _loc17_.y = _loc16_.y;
         _loc17_.height = 196;
         addChild(_loc17_);
         --_loc13_.x;
         _loc18_.y = _loc17_.y;
         _loc18_.height = 196;
         addChild(_loc18_);
         --_loc15_.x;
         _loc19_.y = _loc18_.y;
         _loc19_.height = 196;
         addChild(_loc19_);
         --_loc11_.x;
         _loc20_.y = _loc19_.y;
         _loc20_.height = 196;
         addChild(_loc20_);
         var _loc21_:ScrollPane = new ScrollPane(480,190);
         _loc21_.x = 13;
         _loc21_.y = 61;
         addChild(_loc21_);
         this.sp = new UISprite();
         _loc21_.addToPane(this.sp);
         this.outDesc = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.outDesc.x = 65;
         this.outDesc.y = 281;
         this.outDesc.width = 365;
         this.outDesc.autoSize = "center";
         addChild(this.outDesc);
         this.outDesc1 = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.outDesc1.x = 65;
         this.outDesc1.y = 296;
         this.outDesc1.width = 365;
         this.outDesc1.autoSize = "center";
         addChild(this.outDesc1);
         AppFacade.instance.registerMediator(new ChallengeGuildGainsMediator(this));
      }
      
      public function showData(param1:Object) : void
      {
         var arr:Array = null;
         var winArr:Array = null;
         var loseArr:Array = null;
         var replayGrades:Object = null;
         var id:int = 0;
         var serverIDArr:Array = null;
         var xml:XML = null;
         var key:* = undefined;
         var i:int = 0;
         var item:ChallengeGuildGainsItem = null;
         var numUI:UISkin = null;
         var num:int = 0;
         var num1:int = 0;
         var numUI1:UISkin = null;
         var numUI2:UISkin = null;
         var num2:int = 0;
         var num3:int = 0;
         var numUI3:UISkin = null;
         var numUI4:UISkin = null;
         var data:Object = param1;
         arr = [];
         winArr = [];
         loseArr = [];
         replayGrades = data.audition;
         id = int(MainData.getInstance().guildChallengeData.id);
         serverIDArr = MainData.getInstance().userData.all_servers;
         xml = XmlManager.getXml("guildConquest").elements().(@id == id)[0];
         while(this.sp.numChildren > 0)
         {
            this.sp.removeChildAt(0);
         }
         for(key in replayGrades)
         {
            arr.push(replayGrades[key]);
         }
         arr = arr.sort(this.sortFun);
         i = 0;
         while(i < arr.length)
         {
            item = new ChallengeGuildGainsItem();
            item.y = 2 + i * item.height;
            item.setData(arr[i],arr.length - i);
            this.sp.addChild(item);
            if(arr[i].winer.guild_id == MainData.getInstance().guildData.guild_id && serverIDArr.indexOf(arr[i].winer.server_id) != -1)
            {
               winArr.push(arr[i]);
            }
            else
            {
               loseArr.push(arr[i]);
            }
            i++;
         }
         if(winArr.length <= 9)
         {
            numUI = UIManager.getUISkin("war" + winArr.length);
            numUI.x = 206;
            numUI.y = -24;
            this.addChild(numUI);
         }
         else
         {
            num = winArr.length / 10;
            num1 = winArr.length % 10;
            numUI1 = UIManager.getUISkin("war" + num);
            numUI1.x = 197;
            numUI1.y = -24;
            this.addChild(numUI1);
            numUI2 = UIManager.getUISkin("war" + num1);
            numUI2.x = 216;
            numUI2.y = -24;
            this.addChild(numUI2);
         }
         if(loseArr.length <= 9)
         {
            numUI = UIManager.getUISkin("war" + loseArr.length);
            numUI.x = 265;
            numUI.y = -24;
            this.addChild(numUI);
         }
         else
         {
            num2 = loseArr.length / 10;
            num3 = loseArr.length % 10;
            numUI3 = UIManager.getUISkin("war" + num2);
            numUI3.x = 257;
            numUI3.y = -24;
            this.addChild(numUI3);
            numUI4 = UIManager.getUISkin("war" + num3);
            numUI4.x = 280;
            numUI4.y = -24;
            this.addChild(numUI4);
         }
         this.outDesc.text = Globalization.getString("ChallageGuildMatch.8");
         this.outDesc1.text = StringUtil.substitute(Globalization.getString("ChallageGuildMatch.9"),xml.@last_loseNum,xml.@select_gap_time / 60);
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(ChallengeGuildGainsMediator.NAME);
      }
      
      private function sortFun(param1:Object, param2:Object) : Number
      {
         var _loc3_:int = int(param1.replay.substr(4));
         var _loc4_:int = int(param2.replay.substr(4));
         if(_loc3_ < _loc4_)
         {
            return 1;
         }
         if(_loc3_ == _loc4_)
         {
            return 0;
         }
         return -1;
      }
   }
}

