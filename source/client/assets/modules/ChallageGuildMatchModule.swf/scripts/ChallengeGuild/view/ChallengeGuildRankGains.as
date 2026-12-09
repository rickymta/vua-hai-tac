package ChallengeGuild.view
{
   import ChallengeGuild.mediator.ChallengeGuildRankGainsMediator;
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
   
   public class ChallengeGuildRankGains extends PopUpWindow
   {
      
      public var sp:UISprite;
      
      public var outDesc:Label;
      
      public var outDesc1:Label;
      
      public var txt2:Label;
      
      public function ChallengeGuildRankGains()
      {
         super(515,347);
         this.isLive = false;
         this.setTitleImageData(UIManager.getUISkin("guildMatchGains").bitmapData);
         var _loc1_:UISkin = UIManager.getUISkin("intro_small_bg");
         _loc1_.x = 10;
         _loc1_.y = 31;
         _loc1_.setSize(490,230);
         addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("text_bg_2");
         _loc2_.x = 50;
         _loc2_.y = 275;
         _loc2_.setSize(400,50);
         addChild(_loc2_);
         var _loc3_:Label = new Label(Globalization.getString("matchRule.22"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc3_.x = 10;
         _loc3_.y = 36;
         _loc3_.width = 110;
         _loc3_.autoSize = "center";
         addChild(_loc3_);
         var _loc4_:UISkin = UIManager.getUISkin("split_vertical_short");
         _loc4_.x = 120;
         _loc4_.y = 36;
         addChild(_loc4_);
         this.txt2 = new Label(Globalization.getString("ChallageGuildMatch.39"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.txt2.x = 120;
         this.txt2.y = 36;
         this.txt2.width = 90;
         this.txt2.autoSize = "center";
         addChild(this.txt2);
         var _loc5_:UISkin = UIManager.getUISkin("split_vertical_short");
         _loc5_.x = 210;
         _loc5_.y = 36;
         addChild(_loc5_);
         var _loc6_:Label = new Label(Globalization.getString("matchRule.26"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc6_.x = 210;
         _loc6_.y = 36;
         _loc6_.width = 110;
         _loc6_.autoSize = "center";
         addChild(_loc6_);
         var _loc7_:UISkin = UIManager.getUISkin("split_vertical_short");
         _loc7_.x = 320;
         _loc7_.y = 36;
         addChild(_loc7_);
         var _loc8_:Label = new Label(Globalization.getString("ChallageGuildMatch.7"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc8_.x = 320;
         _loc8_.y = 36;
         _loc8_.width = 60;
         _loc8_.autoSize = "center";
         addChild(_loc8_);
         var _loc9_:UISkin = UIManager.getUISkin("split_vertical_short");
         _loc9_.x = 380;
         _loc9_.y = 36;
         addChild(_loc9_);
         var _loc10_:Label = new Label(Globalization.getString("matchRule.25"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc10_.x = 380;
         _loc10_.y = 36;
         _loc10_.width = 90;
         _loc10_.autoSize = "center";
         addChild(_loc10_);
         var _loc11_:UISkin = UIManager.getUISkin("split_vertical_short");
         _loc11_.x = 470;
         _loc11_.y = 36;
         addChild(_loc11_);
         --_loc4_.x;
         _loc12_.y = _loc4_.y + _loc4_.height + 1;
         _loc12_.height = 196;
         addChild(_loc12_);
         --_loc5_.x;
         _loc13_.y = _loc12_.y;
         _loc13_.height = 196;
         addChild(_loc13_);
         --_loc9_.x;
         _loc14_.y = _loc13_.y;
         _loc14_.height = 196;
         addChild(_loc14_);
         --_loc11_.x;
         _loc15_.y = _loc14_.y;
         _loc15_.height = 196;
         addChild(_loc15_);
         --_loc7_.x;
         _loc16_.y = _loc15_.y;
         _loc16_.height = 196;
         addChild(_loc16_);
         var _loc17_:ScrollPane = new ScrollPane(480,190);
         _loc17_.x = 13;
         _loc17_.y = 61;
         addChild(_loc17_);
         this.sp = new UISprite();
         _loc17_.addToPane(this.sp);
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
         AppFacade.instance.registerMediator(new ChallengeGuildRankGainsMediator(this));
      }
      
      public function showData(param1:Object, param2:Object) : void
      {
         var arr:Array = null;
         var promotionArr:Array = null;
         var replayGrades:Object = null;
         var id:int = 0;
         var xml:XML = null;
         var key:* = undefined;
         var m:int = 0;
         var j:int = 0;
         var i:int = 0;
         var serverIDArr:Array = null;
         var value:* = undefined;
         var guild_id:String = null;
         var re_guild_id:String = null;
         var item:ChallengeGuildGainsItem = null;
         var data:Object = param1;
         var obj:Object = param2;
         arr = [];
         promotionArr = [];
         replayGrades = data.audition;
         id = int(MainData.getInstance().guildChallengeData.id);
         xml = XmlManager.getXml("guildConquest").elements().(@id == id)[0];
         while(this.sp.numChildren > 0)
         {
            this.sp.removeChildAt(0);
         }
         for(key in replayGrades)
         {
            arr.push(replayGrades[key]);
         }
         arr.sortOn("replay",Array.DESCENDING);
         m = 0;
         while(m < data.finals.length)
         {
            serverIDArr = MainData.getInstance().userData.all_servers;
            i = 0;
            while(i < serverIDArr.length)
            {
               if(data.finals[m].guild_id == MainData.getInstance().guildData.guild_id && serverIDArr.indexOf(data.finals[m].guild_server_id) != -1)
               {
                  guild_id = String(data.finals[m].guild_id) + "_" + String(serverIDArr[i]);
                  re_guild_id = String(data.finals[m].re_guild_id) + "_" + String(data.finals[m].re_guild_server_id);
               }
               else
               {
                  guild_id = String(data.finals[m].re_guild_id) + "_" + String(serverIDArr[i]);
                  re_guild_id = String(data.finals[m].guild_id) + "_" + String(data.finals[m].guild_server_id);
               }
               for(value in obj)
               {
                  if(guild_id == value)
                  {
                     if(obj[guild_id].final_rank >= obj[re_guild_id].final_rank)
                     {
                        promotionArr.push({
                           "value":data.finals[m],
                           "rank":int(obj[guild_id].final_rank)
                        });
                     }
                     else
                     {
                        promotionArr.push({
                           "value":data.finals[m],
                           "rank":int(obj[re_guild_id].final_rank)
                        });
                     }
                  }
               }
               i++;
            }
            m++;
         }
         promotionArr.sortOn("rank",Array.NUMERIC,Array.DESCENDING);
         j = 0;
         while(j < promotionArr.length)
         {
            item = new ChallengeGuildGainsItem();
            item.y = 2 + j * item.height;
            item.setRankData(promotionArr[j]);
            this.sp.addChild(item);
            j++;
         }
         i = 0;
         while(i < arr.length)
         {
            item = new ChallengeGuildGainsItem();
            item.y = 4 + (i + j) * item.height;
            item.setData(arr[i],arr.length - i);
            this.sp.addChild(item);
            i++;
         }
         this.outDesc.text = Globalization.getString("ChallageGuildMatch.23");
         this.outDesc1.text = StringUtil.substitute(Globalization.getString("ChallageGuildMatch.24"),xml.@battle_gap_time / 60);
      }
      
      public function initTeamDatas(param1:Array) : void
      {
         var _loc3_:Object = null;
         var _loc4_:ChallengeGuildGainsItem = null;
         var _loc2_:* = 0;
         for each(_loc3_ in param1)
         {
            _loc4_ = new ChallengeGuildGainsItem();
            _loc4_.y = 2 + _loc2_++ * _loc4_.height;
            _loc4_.setTeamData(_loc3_);
            this.sp.addChild(_loc4_);
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(ChallengeGuildRankGainsMediator.NAME);
      }
   }
}

