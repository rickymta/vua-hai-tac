package game.core.scene
{
   public class GameSceneConfig
   {
      
      public static const GAMESCENEXML:XML = <root>
	<!--城镇 -->
	<scene id="1" name="module_TownMap" layer="1" relation="module_UserInfoBox,module_BottomButtonModule,module_Chat,module_TaskTrack,module_TopSpecialButtonModule,module_TopButtonModule,module_TopReforceBarModule,module_ValuableBook,module_BoardCast,module_LatestActivity" exit="CS_TOWN_LEAVE" isShow="true"/>

	<!--副本 -->
	<scene id="2" name="COPY_MAP" layer="1" relation="module_UserInfoBox,module_BottomButtonModule,module_Chat,module_TaskTrack,module_TopReforceBarModule,module_ValuableBook,module_BoardCast" exit="CS_COPY_LEAVECOPY" isHide="true"/>

	<!--战斗 -->
	<scene id="3" name="Battle" layer="3" relation="module_Chat,module_BoardCast" exit="" isHide="true"/>
		
	<!--世界资源矿 -->
	<scene id="4" name="module_WorldResourcesScene" layer="1" relation="module_UserInfoBox,module_BottomButtonModule,module_Chat,module_TopReforceBarModule,module_BoardCast" exit="CS_PORT_LEAVEPORTRESOURCE"/>

	<!--世界地图 -->
	<scene id="5" name="module_WorldMapScene" layer="1" relation="module_BoardCast" exit=""/>

	<!--港口 -->
	<scene id="6" name="module_WorldPortShipScene" layer="1" relation="module_UserInfoBox,module_BottomButtonModule,module_Chat,module_TaskTrack,module_TopReforceBarModule,module_BoardCast" exit="CS_PORT_LEAVEPORT"/>

	<!--主船 -->
	<scene id="7" name="module_SailBoatModule" layer="2" relation="module_UserInfoBox,module_BottomButtonModule,module_Chat,module_TaskTrack,module_BoardCast" exit=""/>

	<!--公会俱乐部 -->
	<scene id="8" name="module_TownMap" layer="1" relation="module_UserInfoBox,module_BottomButtonModule,module_Chat,module_TaskTrack,module_TopSpecialButtonModule,module_TopButtonModule,module_TopReforceBarModule,module_BoardCast,module_LatestActivity" exit="CS_GUILD_LEAVECLUB"/>

	<!--资源战 -->
	<scene id="9" name="battleField" layer="1" relation="module_Chat,module_BoardCast" exit=""/>

	<!--寻宝 -->
	<scene id="10" name="treasureScene" layer="2" relation="module_Chat,module_UserTenurePanel,module_BoardCast" exit=""/>

	<!--世界boss -->
	<scene id="11" name="module_TownMap" layer="1" relation="module_UserInfoBox,module_BottomButtonModule,module_Chat,module_BoardCast" exit="CS_BOSS_LEAVEBOSSCOPY"/>

	<!--竞技场 -->
	<scene id="12" name="module_Game_Arena" layer="2" relation="module_BottomButtonModule,module_Chat,module_UserTenurePanel,module_BoardCast" exit="CS_REQUEST_LEAVE_EARENA"/>

	<!--装备制作 -->
	<scene id="13" name="module_Equipment" layer="2" relation="module_UserTenurePanel,module_BoardCast" exit=""/>

	<!--团战 -->
	<scene id="14" name="teamWar" layer="3" relation="module_Chat,module_BoardCast" exit="CS_ELITECOPY_LEAVE" isHide="true"/>

	<!--精英副本 -->
	<scene id="15" name="COPY_EliteCopyMapModule" layer="1" relation="module_UserInfoBox,module_BottomButtonModule,module_Chat,module_BoardCast" exit="CS_ELITECOPY_LEAVE"/>

	<!--海贼战场 -->
	<scene id="16" name="PIRATE_BATTLE_FIELD_MODULE" layer="2" relation="module_Chat,module_BoardCast" exit=""/>

	<!--擂台 -->
	<scene id="18" name="CHALLENGE_SCENCE" layer="2" relation="module_UserInfoBox,module_Chat" exit="" isShow="true"/>

	<!--英雄副本 -->
	<scene id="19" name="COPY_HeroCopyMapModule" layer="1" relation="module_UserInfoBox,module_BottomButtonModule,module_Chat" exit="CS_HEROCOPY_LEAVE"/>

	<!--影魂 -->
	<scene id="20" name="MODULE_SOUL" layer="2" relation="module_Chat,module_UserTenurePanel" exit=""/>

	<!--宝石探索 -->
	<scene id="21" name="MODULE_EXPLORE" layer="2" relation="module_Chat,module_UserTenurePanel" exit=""/>

	<!--材料开采 -->
	<scene id="22" name="ALLBLUE_MODULE" layer="2" relation="module_Chat,module_UserTenurePanel" exit=""/>

	<!--养鱼 -->
	<scene id="24" name="ALL_BLUE_BREED_FISH" layer="2" relation="module_Chat,module_UserTenurePanel" exit=""/>
	<!--宠物 -->		
	<scene id="23" name="module_PetSceneSprite" layer="2" relation="module_UserInfoBox,module_Chat" exit=""/>
	<!--跨服擂台 -->		
	<scene id="25" name="module_ServiceWarModule" layer="2" relation="module_UserInfoBox,module_Chat" exit="" isShow="true"/>
			
	<!--跨服战膜拜 -->		
	<scene id="26" name="SERVICE_CHALLENGE_WORSHIP" layer="2" relation="module_Chat" exit=""/>

	<!--新世界资源矿 -->
	<scene id="27" name="NEW_WORLD_MINE_MODULE" layer="1" relation="module_UserInfoBox,module_BottomButtonModule,module_Chat,module_TopReforceBarModule,module_BoardCast" exit="CS_NEW_WORLD_MINE_LEAVE"/>

	<!--深渊 -->
	<scene id="29" name="module_TownMap" layer="1" relation="module_UserInfoBox,module_Chat" exit="" isShow="true"/>
			
	<!--推进城 -->		
	<scene id="28" name="module_tower_fight" layer="2" relation="module_Chat,module_UserTenurePanel" exit=""/>
			
	<!--卡牌 -->
	<scene id="30" name="MODULE_CARD" layer="2" relation="module_Chat" exit="" isHide="true"/>
		
	<!--恶魔果实树 -->
	<scene id="31" name="DEVIL_FRUIT_TREE_MODULE" layer="2" relation="module_Chat,module_BoardCast,module_UserTenurePanel" exit=""/>
			
	<!--挖矿 -->
	<scene id="32" name="MODULE_CRYSTAL" layer="2" relation="module_Chat,module_UserTenurePanel" exit=""/>
			
	<scene id="33" name="MODULE_GUILDWAR" layer="2" relation="module_UserInfoBox,module_Chat" exit="" isShow="true"/>
			
	<!--跨服公会战 膜拜 -->
	<scene id="34" name="MODULE_GUILDWORSHIPWINDOW" layer="2" relation="module_Chat,module_UserInfoBox" exit=""/>		
	
	<!--血战场景 -->
	<scene id="35" name="BLOODY_WAR_MODULE" layer="1" relation="module_Chat" exit="CS_BLOOD_WAR_LEAVE" isShow="true"/>
			
    <!--推图比赛 -->		
	<scene id="36" name="MODULE_PUSHCOPY_MATCH" layer="2" relation="module_Chat,module_UserTenurePanel" exit=""/>
		
	<!--进击大将 -->
	<scene id="37" name="ATTACK_ON_GENERALS_FIGHT_MODULE" layer="2" relation="module_Chat,module_BoardCast" exit=""/>		
	<scene id="38" name="ATTACK_ON_GENERALS_TEAM_MODULE" layer="2" relation="module_Chat,module_BoardCast" exit=""/>

	<closeModule name="module_UserInfoBox,module_BottomButtonModule,module_Chat,module_TownSmallMap,module_TaskTrack,module_TopSpecialButtonModule,module_UserTenurePanel,module_TopButtonModule,module_TopReforceBarModule,module_ValuableBook,module_BoardCast,module_CampBtnModule,module_LatestActivity"/>
	<!--神秘海域 -->
	<scene id="39" name="MODULE_CRUISE" layer="2" relation="module_Chat,module_UserTenurePanel" exit=""/>
			
	<!--跨服组队积分赛 -->
	<scene id="40" name="TEAM_CONQUEST_WINDOWN" layer="1" relation="module_Chat,module_UserInfoBox" exit="" isShow="true"/>	
			
	<!--跨服组队 擂台赛 -->
	<scene id="41" name="TEAM_CHALLENGE_SCENCE_WINDOWN" layer="2" relation="module_UserInfoBox,module_Chat" exit="" isShow="true"/>
	<!--跨服组队 膜拜 -->
	<scene id="42" name="MODULE_CROSSTEAMWORSHIPWINDOW" layer="2" relation="module_Chat" exit="" isShow="true"/>

	<!--霸气 -->
	<scene id="43" name="MANLY_MODULE" layer="2" relation="module_Chat,module_BoardCast,module_UserTenurePanel" exit=""/>	
			
	<!--海魂 -->
	<scene id="44" name="SEA_SOUL_MODULE" layer="2" relation="module_Chat,module_UserTenurePanel" exit=""/>
		
	<!--跨服船战 -->
	<scene id="45" name="CROSS_SERVER_SHIP_FIGHT_MODULE" layer="2" relation="module_Chat,module_BoardCast,WORLD_BOAT_BOARDPANE_MODULE" exit=""/>

	<!--海贼角斗 -->
	<scene id="46" name="module_TownMap" layer="1" relation="module_Chat,module_BoardCast,module_UserTenurePanel" exit=""/>
			
	<!--元素系统 -->
	<scene id="47" name="ELEMENT_SYSYTEM_MODULE" layer="2" relation="module_Chat,module_BoardCast,module_UserTenurePanel" exit=""/>
   
    <!--强者远征 -->
	<scene id="48" name="EXPEDITIONWORD" layer="1" relation="module_Chat,module_UserTenurePanel" exit=""/>
			
	<!--精灵森林 -->
	<scene id="49" name="module_SpiritForest" layer="2" relation="module_UserInfoBox,module_Chat" exit=""/>

	<!--巅峰十二宫 -->
	<scene id="50" name="PEAKEDNESS_MAIN_MODULE" layer="1" relation="module_Chat,module_UserTenurePanel" exit=""/>
			
	<!--巅峰王者主界面 -->
	<scene id="53" name="PEAK_KING_MAINSENCEMODULE" layer="2" relation="module_Chat,module_UserInfoBox" exit=""/>	
	<!--名人堂主界面 -->
	<scene id="54" name="HALL_OFFAME_MAINSENCE_MODULE" layer="2" relation="module_Chat,module_UserInfoBox" exit=""/>
	<!--巅峰王者32强 -->
	<scene id="51" name="KINGPEAK_CHOICENESS_MODULE" layer="2" relation="module_Chat" exit="" isShow="true"/>
	<!--伙伴试炼 -->
	<scene id="55" name="PERTNERORDEAL_MAIN_MODULE" layer="1" relation="module_UserTenurePanel,module_Chat" exit=""/>


    </root>;
      
      public function GameSceneConfig()
      {
         super();
      }
   }
}

