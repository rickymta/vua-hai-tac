package game.manager
{
   import flash.display.BitmapData;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISkinRef;
   
   public class UIManager
   {
      
      private static var dicScale9Grid:Object;
      
      private static var dicUICache:Dictionary = new Dictionary();
      
      public function UIManager()
      {
         super();
      }
      
      private static function initDefaultSkin() : void
      {
         if(!dicScale9Grid)
         {
            dicScale9Grid = {};
            dicScale9Grid["btn_normal"] = new Rectangle(23,14,10,1);
            dicScale9Grid["tab_up_smallbg"] = new Rectangle(26,6,17,1);
            dicScale9Grid["btn_check"] = null;
            dicScale9Grid["btn_radio"] = null;
            dicScale9Grid["pane_normal"] = new Rectangle(6,6,2,2);
            dicScale9Grid["list_select"] = new Rectangle(5,5,5,5);
            dicScale9Grid["scroll_track_bg"] = new Rectangle(2,6,1,9);
            dicScale9Grid["scroll_up"] = null;
            dicScale9Grid["scroll_down"] = null;
            dicScale9Grid["scroll_btn"] = new Rectangle(4,4,1,2);
            dicScale9Grid["sliderTrack"] = new Rectangle(1,1,5,2);
            dicScale9Grid["slider_track2"] = new Rectangle(13,3,1,1);
            dicScale9Grid["tab_up"] = new Rectangle(12,9,9,1);
            dicScale9Grid["tab_up_small"] = new Rectangle(11,12,9,1);
            dicScale9Grid["tab_down"] = new Rectangle(10,10,25,4);
            dicScale9Grid["tab_bg"] = new Rectangle(8,6,10,1);
            dicScale9Grid["pane_tips"] = new Rectangle(5,5,6,6);
            dicScale9Grid["btn_add"] = null;
            dicScale9Grid["btn_reduce"] = null;
            dicScale9Grid["win_bg"] = new Rectangle(42,50,22,16);
            dicScale9Grid["btn_close"] = null;
            dicScale9Grid["slot_bg"] = new Rectangle(10,10,36,36);
            dicScale9Grid["slot_mask"] = new Rectangle(10,10,30,30);
            dicScale9Grid["slot_bg_disable"] = new Rectangle(10,10,36,36);
            dicScale9Grid["win_npc"] = new Rectangle(74,199,12,13);
            dicScale9Grid["label_money"] = new Rectangle(38,8,9,1);
            dicScale9Grid["line"] = null;
            dicScale9Grid["group_bg"] = new Rectangle(24,20,22,20);
            dicScale9Grid["button_purple"] = new Rectangle(10,10,11,1);
            dicScale9Grid["button_big"] = new Rectangle(10,10,11,1);
            dicScale9Grid["TopspeedBtnSkin"] = new Rectangle(10,10,11,1);
            dicScale9Grid["chat_button"] = new Rectangle(6,7,4,1);
            dicScale9Grid["chat_tab"] = new Rectangle(5,10,7,1);
            dicScale9Grid["channelList_bg"] = new Rectangle(5,8,7,12);
            dicScale9Grid["chat_input_bg"] = new Rectangle(45,12,4,2);
            dicScale9Grid["money_bg"] = new Rectangle(30,10,20,5);
            dicScale9Grid["btn_topMenu"] = new Rectangle(7,6,9,1);
            dicScale9Grid["guildEndPlayBtn"] = new Rectangle(8,5,8,1);
            dicScale9Grid["guildJoinPlayBtn"] = new Rectangle(8,5,8,1);
            dicScale9Grid["exp_bar"] = new Rectangle(30,3,50,1);
            dicScale9Grid["exp_bg"] = new Rectangle(30,3,50,1);
            dicScale9Grid["win_blank"] = new Rectangle(50,26,30,14);
            dicScale9Grid["pro_green"] = new Rectangle(2,1,159,9);
            dicScale9Grid["pro_gray"] = new Rectangle(3,3,1,1);
            dicScale9Grid["pro_org"] = new Rectangle(3,3,1,1);
            dicScale9Grid["pro_red"] = new Rectangle(3,3,1,1);
            dicScale9Grid["pro_blue"] = new Rectangle(3,3,1,1);
            dicScale9Grid["pro_green"] = new Rectangle(3,3,1,1);
            dicScale9Grid["pro_yellow"] = new Rectangle(4,4,1,2);
            dicScale9Grid["pro_gray2"] = new Rectangle(10,9,2,2);
            dicScale9Grid["pro_bg_battle"] = new Rectangle(10,5,10,1);
            dicScale9Grid["pro_bg_reforge"] = new Rectangle(14,8,1,1);
            dicScale9Grid["pro_bg_small"] = new Rectangle(2,1,1,1);
            dicScale9Grid["pro_red_small"] = new Rectangle(2,1,1,1);
            dicScale9Grid["ManlymGrade0"] = new Rectangle(11,6,2,2);
            dicScale9Grid["ManlymGrade1"] = new Rectangle(11,6,2,2);
            dicScale9Grid["ManlymGrade2"] = new Rectangle(11,6,2,2);
            dicScale9Grid["ManlymGrade3"] = new Rectangle(11,6,2,2);
            dicScale9Grid["ManlymGrade4"] = new Rectangle(11,6,2,2);
            dicScale9Grid["ManlymGrade5"] = new Rectangle(11,6,2,2);
            dicScale9Grid["ManlymGrade6"] = new Rectangle(11,6,2,2);
            dicScale9Grid["ManlymGrade7"] = new Rectangle(11,6,2,2);
            dicScale9Grid["ManlymGrade8"] = new Rectangle(11,6,2,2);
            dicScale9Grid["ManlymGrade9"] = new Rectangle(11,6,2,2);
            dicScale9Grid["ManlymGrade10"] = new Rectangle(11,6,2,2);
            dicScale9Grid["ManlymGrade11"] = new Rectangle(11,6,2,2);
            dicScale9Grid["ManlymGrade12"] = new Rectangle(11,6,2,2);
            dicScale9Grid["ManlymGrade13"] = new Rectangle(11,6,2,2);
            dicScale9Grid["ManlymGrade14"] = new Rectangle(11,6,2,2);
            dicScale9Grid["ManlymGrade15"] = new Rectangle(11,6,2,2);
            dicScale9Grid["ManlymGrade16"] = new Rectangle(11,6,2,2);
            dicScale9Grid["ManlymGrade17"] = new Rectangle(11,6,2,2);
            dicScale9Grid["ManlymGrade18"] = new Rectangle(11,6,2,2);
            dicScale9Grid["ManlymGrade19"] = new Rectangle(11,6,2,2);
            dicScale9Grid["ManlymGrade20"] = new Rectangle(11,6,2,2);
            dicScale9Grid["ManlymGrade21"] = new Rectangle(11,6,2,2);
            dicScale9Grid["ManlymGrade22"] = new Rectangle(11,6,2,2);
            dicScale9Grid["ManlymGrade23"] = new Rectangle(11,6,2,2);
            dicScale9Grid["ManlymGrade24"] = new Rectangle(11,6,2,2);
            dicScale9Grid["ManlymGrade25"] = new Rectangle(11,6,2,2);
            dicScale9Grid["ManlymGrade26"] = new Rectangle(11,6,2,2);
            dicScale9Grid["ManlymGrade27"] = new Rectangle(11,6,2,2);
            dicScale9Grid["ManlymGrade28"] = new Rectangle(11,6,2,2);
            dicScale9Grid["ManlymGrade29"] = new Rectangle(11,6,2,2);
            dicScale9Grid["ManlymGrade30"] = new Rectangle(11,6,2,2);
            dicScale9Grid["ManlymBallBgBig"] = new Rectangle(10,6,5,2);
            dicScale9Grid["ManlymBallBgDown"] = new Rectangle(4,30,5,10);
            dicScale9Grid["manlyAdvBgUnder"] = new Rectangle(7,5,8,5);
            dicScale9Grid["button_left"] = new Rectangle(7,6,9,1);
            dicScale9Grid["button_right"] = new Rectangle(7,6,9,1);
            dicScale9Grid["lock_bg"] = new Rectangle(8,7,5,7);
            dicScale9Grid["pane_bg"] = new Rectangle(20,30,30,30);
            dicScale9Grid["annouce_bg"] = new Rectangle(8,7,5,7);
            dicScale9Grid["page_bg"] = new Rectangle(4,4,9,1);
            dicScale9Grid["formation_bg"] = new Rectangle(15,15,20,20);
            dicScale9Grid["title_bg"] = new Rectangle(14,8,4,1);
            dicScale9Grid["title_bg_2"] = new Rectangle(5,10,10,1);
            dicScale9Grid["text_bg"] = new Rectangle(80,3,40,12);
            dicScale9Grid["text_bg_2"] = new Rectangle(36,3,7,8);
            dicScale9Grid["TextBG"] = new Rectangle(36,3,7,8);
            dicScale9Grid["text_bg3"] = new Rectangle(27,6,5,7);
            dicScale9Grid["text_bg_8"] = new Rectangle(36,3,7,8);
            dicScale9Grid["level_bg2"] = new Rectangle(114,5,4,1);
            dicScale9Grid["pane_bg_light"] = new Rectangle(13,13,3,3);
            dicScale9Grid["jiezhiSlot"] = new Rectangle(10,10,36,36);
            dicScale9Grid["maoziSlot"] = new Rectangle(10,10,36,36);
            dicScale9Grid["pifengSlot"] = new Rectangle(10,10,36,36);
            dicScale9Grid["shuSlot"] = new Rectangle(10,10,36,36);
            dicScale9Grid["wuqiSlot"] = new Rectangle(10,10,36,36);
            dicScale9Grid["xiangliangSlot"] = new Rectangle(10,10,36,36);
            dicScale9Grid["yifuSlot"] = new Rectangle(10,10,36,36);
            dicScale9Grid["areaBack"] = new Rectangle(72,5,10,5);
            dicScale9Grid["propertyLabelBackSkin"] = new Rectangle(10,10,10,1);
            dicScale9Grid["headSlot"] = new Rectangle(15,15,20,20);
            dicScale9Grid["info_bg"] = new Rectangle(4,30,5,10);
            dicScale9Grid["line2"] = new Rectangle(14,0,2,1);
            dicScale9Grid["equipmentBg"] = new Rectangle(45,24,20,10);
            dicScale9Grid["descBorder"] = new Rectangle(7,5,8,5);
            dicScale9Grid["artisonBg"] = new Rectangle(20,16,30,14);
            dicScale9Grid["image_bg"] = new Rectangle(20,30,30,34);
            dicScale9Grid["group_bg"] = new Rectangle(24,20,22,20);
            dicScale9Grid["pro_achieve_bg"] = new Rectangle(9,9,1,1);
            dicScale9Grid["duihua_bg"] = new Rectangle(231,60,8,60);
            dicScale9Grid["talk_bg"] = new Rectangle(231,60,8,60);
            dicScale9Grid["button2"] = new Rectangle(8,5,8,1);
            dicScale9Grid["button3"] = new Rectangle(7,6,9,1);
            dicScale9Grid["level_bg"] = new Rectangle(61,5,4,1);
            dicScale9Grid["board_bg"] = new Rectangle(5,33,5,7);
            dicScale9Grid["dark_bg"] = new Rectangle(4,5,2,1);
            dicScale9Grid["key_value_bg"] = new Rectangle(68,7,3,4);
            dicScale9Grid["pro_org2"] = new Rectangle(8,8,1,1);
            dicScale9Grid["select_mask"] = new Rectangle(5,7,1,1);
            dicScale9Grid["select_mask_light"] = new Rectangle(5,7,1,1);
            dicScale9Grid["text_bg2"] = new Rectangle(44,4,8,1);
            dicScale9Grid["batlleHeroHead"] = new Rectangle(10,10,30,20);
            dicScale9Grid["achievementScoreArrow"] = null;
            dicScale9Grid["achievementScoreBg"] = null;
            dicScale9Grid["text_bg_4_select"] = new Rectangle(6,6,7,1);
            dicScale9Grid["text_bg_4"] = new Rectangle(6,6,7,1);
            dicScale9Grid["text_bg_6"] = new Rectangle(4,6,2,4);
            dicScale9Grid["pro_blue_bold"] = new Rectangle(7,6,2,1);
            dicScale9Grid["pro_blue2"] = new Rectangle(5,5,1,1);
            dicScale9Grid["pro_achieve_bg2"] = new Rectangle(18,18,1,1);
            dicScale9Grid["parentProgress"] = null;
            dicScale9Grid["pro_org3"] = new Rectangle(8,8,1,1);
            dicScale9Grid["image_bg_selected"] = new Rectangle(20,30,30,34);
            dicScale9Grid["icon_bg"] = new Rectangle(15,15,20,20);
            dicScale9Grid["pro_max"] = new Rectangle(17,37,1,1);
            dicScale9Grid["proV_blue"] = new Rectangle(8,8,1,1);
            dicScale9Grid["proV_purple"] = new Rectangle(8,8,1,1);
            dicScale9Grid["proV_red"] = new Rectangle(8,8,1,1);
            dicScale9Grid["split_line2"] = new Rectangle(18,0,5,0);
            dicScale9Grid["btn_up"] = null;
            dicScale9Grid["btn_down"] = null;
            dicScale9Grid["btn_del"] = null;
            dicScale9Grid["button_shout"] = null;
            dicScale9Grid["girl"] = null;
            dicScale9Grid["boy"] = null;
            dicScale9Grid["leader"] = null;
            dicScale9Grid["monday"] = null;
            dicScale9Grid["tuesday"] = null;
            dicScale9Grid["wednesday"] = null;
            dicScale9Grid["thursday"] = null;
            dicScale9Grid["friday"] = null;
            dicScale9Grid["saturday"] = null;
            dicScale9Grid["sunday"] = null;
            dicScale9Grid["text_bg_3"] = new Rectangle(0,3,6,12);
            dicScale9Grid["text_bg_10"] = new Rectangle(3,6,9,3);
            dicScale9Grid["bg_v1"] = new Rectangle(8,12,16,20);
            dicScale9Grid["bg_v2"] = new Rectangle(5,70,18,12);
            dicScale9Grid["bg_v5"] = new Rectangle(5,0,5,2);
            dicScale9Grid["brave"] = null;
            dicScale9Grid["fightAgain"] = null;
            dicScale9Grid["sword"] = null;
            dicScale9Grid["vs38X24"] = null;
            dicScale9Grid["battleFieldShield"] = null;
            dicScale9Grid["arrowboss"] = null;
            dicScale9Grid["battleFieldVS"] = null;
            dicScale9Grid["btnThrowFlower"] = null;
            dicScale9Grid["btnThrowEgg"] = null;
            dicScale9Grid["black_bg"] = new Rectangle(16,15,19,15);
            dicScale9Grid["black_bg2"] = new Rectangle(16,15,19,15);
            dicScale9Grid["black_bg3"] = new Rectangle(7,5,8,5);
            dicScale9Grid["black_bg4"] = new Rectangle(16,15,19,15);
            dicScale9Grid["black_bg5"] = new Rectangle(16,15,19,15);
            dicScale9Grid["text_bg_2"] = new Rectangle(36,3,7,8);
            dicScale9Grid["glow_blue"] = new Rectangle(9,8,2,2);
            dicScale9Grid["select_mask_bluej"] = new Rectangle(5,5,4,4);
            dicScale9Grid["selected_general"] = new Rectangle(8,7,2,3);
            dicScale9Grid["focus_general"] = new Rectangle(4,3,2,3);
            dicScale9Grid["text_bg_9"] = new Rectangle(8,26,3,8);
            dicScale9Grid["pro_red_tiny"] = new Rectangle(2,1,1,2);
            dicScale9Grid["bg_v3"] = new Rectangle(10,5,13,6);
            dicScale9Grid["win_guide"] = new Rectangle(64,43,6,6);
            dicScale9Grid["notice_bg"] = new Rectangle(16,10,2,1);
            dicScale9Grid["train_bg"] = new Rectangle(7,5,8,5);
            dicScale9Grid["arrow_bg"] = new Rectangle(34,24,1,5);
            dicScale9Grid["green_bottombg"] = new Rectangle(38,34,8,2);
            dicScale9Grid["battleHelp_Btn_change"] = new Rectangle(10,10,11,1);
            dicScale9Grid["button_red"] = new Rectangle(23,14,10,1);
            dicScale9Grid["pane_bg_black"] = new Rectangle(13,13,3,3);
            dicScale9Grid["bg_hero_blue"] = new Rectangle(4,32,2,3);
            dicScale9Grid["bg_hero_red"] = new Rectangle(4,32,2,3);
            dicScale9Grid["bg_hero_normal"] = new Rectangle(4,32,2,3);
            dicScale9Grid["pro_preciouse_bar"] = new Rectangle(32,9,1,1);
            dicScale9Grid["proV_red_preciouse"] = new Rectangle(5,5,1,1);
            dicScale9Grid["text_bg_11"] = new Rectangle(10,6,5,1);
            dicScale9Grid["intro_bg"] = new Rectangle(34,37,13,7);
            dicScale9Grid["cornerLine_black"] = new Rectangle(2,11,5,3);
            dicScale9Grid["cornerLine_light"] = new Rectangle(2,11,5,3);
            dicScale9Grid["line_black"] = new Rectangle(3,4,3,1);
            dicScale9Grid["line_light"] = new Rectangle(3,4,3,1);
            dicScale9Grid["text_bg_13"] = new Rectangle(8,7,5,7);
            dicScale9Grid["holiday_BG"] = new Rectangle(258,13,8,10);
            dicScale9Grid["button_close_red"] = new Rectangle(10,10,11,1);
            dicScale9Grid["pro_yellow2"] = new Rectangle(7,6,2,1);
            dicScale9Grid["intro_small_bg"] = new Rectangle(26,35,8,5);
            dicScale9Grid["splite_small_hor"] = new Rectangle(4,1,3,1);
            dicScale9Grid["split_small_ver"] = new Rectangle(2,3,1,3);
            dicScale9Grid["battle_result_label_back"] = new Rectangle(5,10,11,1);
            dicScale9Grid["win_blank"] = new Rectangle(50,26,30,14);
            dicScale9Grid["battle_result_bg"] = new Rectangle(24,20,22,20);
            dicScale9Grid["battle_text_BG"] = new Rectangle(80,3,40,12);
            dicScale9Grid["battle_formationNameBG"] = new Rectangle(7,5,8,5);
            dicScale9Grid["battle_result_label_back"] = new Rectangle(5,10,11,1);
            dicScale9Grid["battle_result_label_back"] = new Rectangle(5,10,11,1);
            dicScale9Grid["text_bg_15"] = new Rectangle(88,6,8,6);
            dicScale9Grid["pane_bg_1"] = new Rectangle(220,88,8,6);
            dicScale9Grid["text_bg_16"] = new Rectangle(54,5,2,4);
            dicScale9Grid["petSayWord_bg"] = new Rectangle(50,20,1,4);
            dicScale9Grid["honourBorder"] = new Rectangle(13,49,1,4);
            dicScale9Grid["text_bg_17"] = new Rectangle(162,5,6,6);
            dicScale9Grid["container_bg"] = new Rectangle(10,81,3,2);
            dicScale9Grid["PirateGroupWarGroupABar"] = new Rectangle(3,3,1,1);
            dicScale9Grid["PirateGroupWarGroupBBar"] = new Rectangle(3,3,1,1);
            dicScale9Grid["button_purple"] = new Rectangle(10,10,11,1);
            dicScale9Grid["HornOutputBg"] = new Rectangle(30,25,20,15);
            dicScale9Grid["HornColorBoxBg"] = new Rectangle(5,5,4,3);
            dicScale9Grid["NewWorldMineBG"] = new Rectangle(14,33,2,1);
            dicScale9Grid["tower_green"] = new Rectangle(3,3,1,1);
            dicScale9Grid["DevilFruitTreeModuleGrowScaleBG"] = new Rectangle(8,4,3,1);
            dicScale9Grid["DevilFruitTreeModuleGrowScale"] = new Rectangle(8,6,2,1);
            dicScale9Grid["DevilFruitTreeModuleSayBG"] = new Rectangle(50,20,1,4);
            dicScale9Grid["playerReturn_prizebg"] = new Rectangle(88,23,4,10);
            dicScale9Grid["donateTxtBg"] = new Rectangle(20,30,30,30);
            dicScale9Grid["text_bg_18"] = new Rectangle(193,7,16,6);
            dicScale9Grid["worldTreePrizeBg"] = new Rectangle(139,22,3,8);
            dicScale9Grid["mail_Bg"] = null;
            dicScale9Grid["crtstal_BG2"] = new Rectangle(36,3,7,8);
            dicScale9Grid["BloodWarIcon5"] = new Rectangle(49,14,40,6);
            dicScale9Grid["BloodWarIcon6"] = new Rectangle(144,11,4,7);
            dicScale9Grid["cardSlotBg"] = new Rectangle(7,5,8,5);
            dicScale9Grid["cardExchangeBg"] = new Rectangle(5,10,10,1);
            dicScale9Grid["curBg"] = new Rectangle(4,32,2,3);
            dicScale9Grid["nextBg"] = new Rectangle(4,32,2,3);
            dicScale9Grid["stridePrizeBg"] = new Rectangle(112,13,3,3);
            dicScale9Grid["AttackOnGeneralsFightUserHeroListBG"] = new Rectangle(11,11,2,2);
            dicScale9Grid["AttackOnGeneralsTeamLine"] = new Rectangle(14,0,2,1);
            dicScale9Grid["blue_win_bg"] = new Rectangle(42,50,22,16);
            dicScale9Grid["answerGroupBg"] = new Rectangle(13,13,3,3);
            dicScale9Grid["bottomTeamUI"] = new Rectangle(4,32,2,3);
            dicScale9Grid["teamUI"] = new Rectangle(4,32,2,3);
            dicScale9Grid["personBg"] = new Rectangle(16,19,16,15);
            dicScale9Grid["cross_teamBg"] = new Rectangle(13,13,3,3);
            dicScale9Grid["title_bg_red_manly"] = new Rectangle(12,9,4,1);
            dicScale9Grid["info_bg_manly"] = new Rectangle(4,30,5,10);
            dicScale9Grid["text_bg_19"] = new Rectangle(13,13,3,3);
            dicScale9Grid["focus_green"] = new Rectangle(12,13,2,2);
            dicScale9Grid["blueExp"] = new Rectangle(11,5,2,1);
            dicScale9Grid["expBotton"] = new Rectangle(14,8,2,1);
            dicScale9Grid["preferenceshopTimeBg"] = new Rectangle(88,6,8,6);
            dicScale9Grid["preferenceshopItemBg"] = new Rectangle(13,49,1,4);
            dicScale9Grid["CrossServerShipFightModuleEndTopBG1"] = new Rectangle(12,17,2,1);
            dicScale9Grid["CrossServerShipFightModuleEndTopBG2"] = new Rectangle(12,17,2,1);
            dicScale9Grid["CrossServerShipFightModuleEndTopBG3"] = new Rectangle(12,17,2,1);
            dicScale9Grid["worldBoatStrengthenCompBg"] = new Rectangle(4,32,2,3);
            dicScale9Grid["worldBoatStrengthenProBg"] = new Rectangle(36,3,7,8);
            dicScale9Grid["worldBoatResultBg"] = new Rectangle(24,20,22,20);
            dicScale9Grid["worldBoatResultBlack"] = new Rectangle(10,6,5,2);
            dicScale9Grid["decorationSuitBg"] = new Rectangle(13,49,1,4);
            dicScale9Grid["wantedModuleBg"] = new Rectangle(26,35,8,5);
            dicScale9Grid["scratchCardBord"] = new Rectangle(9,8,3,3);
            dicScale9Grid["arrow"] = new Rectangle(6,0,2,1);
            dicScale9Grid["unionShopComBg"] = new Rectangle(20,30,30,30);
            dicScale9Grid["unionShopCompLittleBg"] = new Rectangle(10,6,5,1);
            dicScale9Grid["unionShopItemBg"] = new Rectangle(4,32,2,3);
            dicScale9Grid["unionShopHeadIconBg"] = new Rectangle(10,6,5,1);
            dicScale9Grid["sweepStakeBg"] = new Rectangle(4,32,2,3);
            dicScale9Grid["integralBackCompBg"] = new Rectangle(7,5,8,5);
            dicScale9Grid["elementCompBg"] = new Rectangle(10,6,5,1);
            dicScale9Grid["elementlightCompBg"] = new Rectangle(13,13,3,3);
            dicScale9Grid["expeditionGoldBg"] = new Rectangle(13,49,1,4);
            dicScale9Grid["taskActivity_bg1"] = new Rectangle(4,32,2,3);
            dicScale9Grid["taskActivity_bg2"] = new Rectangle(13,49,1,4);
            dicScale9Grid["taskActivity_bg4"] = new Rectangle(4,32,2,3);
            dicScale9Grid["taskActivity_bg5"] = new Rectangle(13,49,1,4);
            dicScale9Grid["andi"] = new Rectangle(10,6,5,1);
            dicScale9Grid["btn_weekCard"] = new Rectangle(10,10,11,1);
            dicScale9Grid["split_line_weekCard"] = new Rectangle(14,0,2,1);
            dicScale9Grid["bg_underGround"] = new Rectangle(4,32,2,3);
            dicScale9Grid["underGround_littlebg"] = new Rectangle(7,5,8,5);
            dicScale9Grid["underGroundLightbg"] = new Rectangle(13,13,3,3);
            dicScale9Grid["underGroundDarkbg"] = new Rectangle(10,6,5,2);
            dicScale9Grid["info_bg_blue"] = new Rectangle(4,30,5,10);
            dicScale9Grid["bg_edge_blue"] = new Rectangle(10,10,27,27);
            dicScale9Grid["sendCard_bg"] = new Rectangle(42,50,22,16);
            dicScale9Grid["ershiyidianBg"] = new Rectangle(13,13,3,3);
            dicScale9Grid["bg_rank"] = new Rectangle(15,30,178,458);
            dicScale9Grid["expeditionWin"] = new Rectangle(65,40,540,380);
            dicScale9Grid["bg_giftItem"] = new Rectangle(4,32,2,3);
            dicScale9Grid["choose_giftItem"] = new Rectangle(9,9,12,12);
         }
      }
      
      public static function getFileListNORole() : Array
      {
         return ["ui/UIAsset.swf","uiHD/uiHD.swf","modules/CreateRoleModule.swf"];
      }
      
      public static function getFileList() : Array
      {
         return ["ui/UIAsset.swf"];
      }
      
      private static function getScale9Grid(param1:String) : Rectangle
      {
         var _loc2_:Rectangle = dicScale9Grid[param1] as Rectangle;
         if(_loc2_)
         {
            _loc2_ = _loc2_.clone();
         }
         return _loc2_;
      }
      
      public static function getUISkin(param1:String) : UISkin
      {
         return getUISkinWithRect(param1,getScale9Grid(param1));
      }
      
      public static function getMultiUISkin(param1:String) : Vector.<UISkin>
      {
         return getMultiUISkinWithRect(param1,getScale9Grid(param1));
      }
      
      private static function getUISkinWithRect(param1:String, param2:Rectangle = null) : UISkin
      {
         var _loc3_:BitmapData = getUICache(param1,param2) as BitmapData;
         var _loc4_:UISkin = new UISkin(_loc3_,param2);
         _loc4_.isClearOriginalBitmap = !param2;
         return _loc4_;
      }
      
      private static function getMultiUISkinWithRect(param1:String, param2:Rectangle = null) : Vector.<UISkin>
      {
         var _loc5_:BitmapData = null;
         var _loc6_:UISkin = null;
         var _loc3_:Vector.<UISkin> = new Vector.<UISkin>();
         var _loc4_:Vector.<BitmapData> = getCutImgData(param1,3);
         for each(_loc5_ in _loc4_)
         {
            _loc6_ = param2 ? new UISkin(_loc5_,param2) : new UISkinRef(_loc5_,param1,param2);
            _loc3_.push(_loc6_);
         }
         return _loc3_;
      }
      
      private static function getUICache(param1:String, param2:Boolean = true) : Object
      {
         if(!param2)
         {
            return AssetManager.getImgData(param1);
         }
         if(!dicUICache[param1])
         {
            dicUICache[param1] = AssetManager.getImgData(param1);
         }
         return dicUICache[param1];
      }
      
      private static function getCutImgData(param1:String, param2:int) : Vector.<BitmapData>
      {
         var _loc3_:BitmapData = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:Vector.<BitmapData> = null;
         var _loc7_:int = 0;
         var _loc8_:BitmapData = null;
         if(getUICache(param1) is BitmapData)
         {
            _loc3_ = getUICache(param1) as BitmapData;
            _loc4_ = _loc3_.width;
            _loc5_ = _loc3_.height / param2;
            _loc6_ = new Vector.<BitmapData>();
            _loc7_ = 0;
            while(_loc7_ < param2)
            {
               _loc8_ = new BitmapData(_loc4_,_loc5_);
               _loc8_.copyPixels(_loc3_,new Rectangle(0,_loc7_ * _loc5_,_loc4_,_loc5_),new Point(0,0));
               _loc6_.push(_loc8_);
               _loc7_++;
            }
            dicUICache[param1] = _loc6_;
            _loc3_.dispose();
         }
         return getUICache(param1) as Vector.<BitmapData>;
      }
      
      public static function clearSkin(param1:String) : Boolean
      {
         var _loc2_:Object = dicUICache[param1];
         if(!_loc2_)
         {
            return false;
         }
         delete dicUICache[param1];
         var _loc3_:BitmapData = _loc2_ as BitmapData;
         if(_loc3_)
         {
            _loc3_.dispose();
         }
         var _loc4_:Vector.<BitmapData> = _loc2_ as Vector.<BitmapData>;
         var _loc5_:int = 0;
         while(_loc5_ < _loc4_.length)
         {
            _loc3_ = _loc4_[_loc5_];
            _loc3_.dispose();
            _loc4_[_loc5_] = null;
            _loc5_++;
         }
         trace("释放skin",param1);
         return true;
      }
      
      public static function initUIData() : void
      {
         initDefaultSkin();
      }
   }
}

