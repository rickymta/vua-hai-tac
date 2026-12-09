package game.manager
{
   import flash.utils.Dictionary;
   import game.Environment;
   import game.data.copy.CopyNeedMonsterMaping;
   import game.data.town.AbyssRoomElementsInfo;
   import game.data.town.AvatarInfo;
   import game.data.town.MountInfo;
   import game.manager.com.XmlReader;
   import mx.utils.StringUtil;
   
   public final class XmlManager
   {
      
      public static var copyChooserConf:XML;
      
      public static var copyChainConf:XML;
      
      public static var copyConf:XML;
      
      public static var armyConf:XML;
      
      public static var copyHookOnConf:XML;
      
      public static var teamConf:XML;
      
      public static var itemsConf:XML;
      
      public static var goodsConf:XML;
      
      public static var sellersConf:XML;
      
      public static var worldBossConf:XML;
      
      public static var worldBossInspireConf:XML;
      
      public static var bodyConf:XML;
      
      public static var roleConf:XML;
      
      public static var roleConfHash:Object;
      
      public static var petHash:Object;
      
      public static var prestigeHerosConf:XML;
      
      public static var maplogConf:XML;
      
      public static var trayMain:XML;
      
      public static var trayDower:XML;
      
      public static var starts:XML;
      
      public static var starexp:XML;
      
      public static var stargift:XML;
      
      public static var starstone:XML;
      
      public static var starattri:XML;
      
      public static var actionConf:Object;
      
      public static var npcConf:Object;
      
      public static var teleportConf:XML;
      
      public static var taskConf:Object;
      
      public static var chapter:Object;
      
      public static var affixConf:XML;
      
      public static var gemCompose:XML;
      
      public static var strengthen:XML;
      
      public static var pet:XML;
      
      public static var pet_reproduce:XML;
      
      public static var room:XML;
      
      public static var petSkill:XML;
      
      public static var heroTemplete:XML;
      
      public static var monstersTemplete:XML;
      
      public static var monstersData:XML;
      
      public static var cabinUpgradeCost:XML;
      
      public static var trainVassalProject:XML;
      
      public static var dishConf:Object;
      
      public static var questionData:XML;
      
      public static var upgradeData:XML;
      
      public static var exitConf:XML;
      
      public static var townConf:Object;
      
      public static var seaPortConf:Object;
      
      public static var worldresConf:Object;
      
      public static var resConf:Object;
      
      public static var kitchen:XML;
      
      public static var campXml:XML;
      
      public static var cookUpgrade:XML;
      
      public static var exploreInfo:XML;
      
      public static var exploreAccum:XML;
      
      public static var gemExplore:XML;
      
      public static var unionEmblem:XML;
      
      public static var unionEmblemHash:Object;
      
      public static var copyTeamConf:XML;
      
      public static var eliteCopyConf:XML;
      
      public static var heroCopyConf:XML;
      
      public static var talkEventConf:XML;
      
      public static var talksDataConf:XML;
      
      public static var worldResBattleTimeConf:XML;
      
      public static var worldResXMLConf:XML;
      
      public static var worldResConfig:XML;
      
      public static var npcheaderXml:XML;
      
      public static var donateConf:XML;
      
      public static var vipConfing:XML;
      
      public static var speedupConfing:XML;
      
      public static var costConf:XML;
      
      public static var sci_techConf:XML;
      
      public static var copyPrize:XML;
      
      public static var smeltConf:XML;
      
      public static var artisonConf:XML;
      
      public static var copyPrizeType:XML;
      
      public static var temp_msg_content:Object;
      
      public static var treasureConfig:XML;
      
      public static var treasure:XML;
      
      public static var treasureLevel:XML;
      
      public static var skill:XML;
      
      public static var buffer:XML;
      
      public static var heroGiftLevel:XML;
      
      public static var dayTaskConf:Object;
      
      public static var integraltaskConf:XML;
      
      public static var zhuanzhiConf:XML;
      
      public static var achievementParentType:XML;
      
      public static var achievementSubType:XML;
      
      public static var achieve:XML;
      
      public static var opentermConf:XML;
      
      public static var rebirth:XML;
      
      public static var activityXML:XML;
      
      public static var mailXML:XML;
      
      public static var titleXML:XML;
      
      public static var battleBackGround:XML;
      
      public static var roleModelConfig:XML;
      
      public static var gift:Object;
      
      public static var giftPrize:Object;
      
      public static var signXML:XML;
      
      public static var guideXMl:XML;
      
      public static var teamConfigXML:XML;
      
      public static var vipDescXML:XML;
      
      public static var battletalk:XML;
      
      public static var arenaReward:XML;
      
      public static var valuableBook:XML;
      
      public static var rechargeInfo:XML;
      
      public static var open_prize:XML;
      
      public static var duihuan:XML;
      
      public static var campAttackPos:XML;
      
      public static var preciouseExp:XML;
      
      public static var preciouseLevelPropertyList:XML;
      
      public static var goodWillTypeItem:XML;
      
      public static var ActiveStatistics:XML;
      
      public static var xiaofei_leiji_xml:XML;
      
      public static var exploreIntro:XML;
      
      public static var activePrize:XML;
      
      public static var smeltIntro:XML;
      
      public static var soulTransferConfig:XML;
      
      public static var juhunXML:XML;
      
      public static var huoodngjiangli:XML;
      
      public static var jierihuodongXML:XML;
      
      public static var gemExchange:XML;
      
      public static var taojinXml:XML;
      
      public static var hefu_activity:XML;
      
      public static var vipPrivilegeXml:XML;
      
      public static var allBlue:XML;
      
      public static var portresaddtime:XML;
      
      public static var jieri_shop:XML;
      
      public static var huodong_jifen:XML;
      
      public static var pirateBattle:XML;
      
      public static var topLimit:XML;
      
      public static var honourShop:XML;
      
      public static var win_streak:XML;
      
      public static var group_battle_ranking:XML;
      
      public static var elves_level:XML;
      
      public static var elves_function:XML;
      
      public static var gemExp:XML;
      
      public static var speaker:XML;
      
      public static var worship:XML;
      
      public static var group_exchange:XML;
      
      public static var dig_drop:XML;
      
      public static var dig_active:XML;
      
      public static var npc_pirate:XML;
      
      public static var npc_res:XML;
      
      public static var avatar:XML;
      
      public static var avatarInfo:AvatarInfo;
      
      public static var prison:XML;
      
      public static var prisonBig:XML;
      
      public static var prisonSmall:XML;
      
      public static var abyssRoomElementsInfo:AbyssRoomElementsInfo;
      
      public static var abyss_user:XML;
      
      public static var abyss_army:XML;
      
      public static var abyss_armyHash:Object;
      
      public static var abyss_copy:XML;
      
      public static var abyss_copyHash:Object;
      
      public static var abyss_enemyanchor:XML;
      
      public static var abyss_enemyanchorHash:Object;
      
      public static var abyss_room:XML;
      
      public static var abyss_roomHash:Object;
      
      public static var abyss_Teleport:XML;
      
      public static var abyss_TeleportHash:Object;
      
      public static var abyss_trigger:XML;
      
      public static var abyss_triggerHash:Object;
      
      public static var abyss_card:XML;
      
      public static var abyss_question:XML;
      
      public static var abyss_enemyanchorPoint:Object;
      
      public static var ernie:XML;
      
      public static var ernie_reward:XML;
      
      public static var cardXML:XML;
      
      public static var cardName:XML;
      
      public static var cardHeroXML:XML;
      
      public static var fashionStrength:XML;
      
      public static var copyNeedMonsterConf:CopyNeedMonsterMaping;
      
      public static var crystalXML:XML;
      
      public static var crystal_rewardXML:XML;
      
      public static var crystalContentXML:XML;
      
      public static var discount_activity:XML;
      
      public static var discount_goods:XML;
      
      public static var summer_online_prize:XML;
      
      public static var nameChangeXML:XML;
      
      public static var layIn:XML;
      
      public static var foundation:XML;
      
      public static var blood:XML;
      
      public static var blood_exchange:XML;
      
      public static var blood_ponits:XML;
      
      public static var blood_properties:XML;
      
      public static var blood_role_img:XML;
      
      public static var card_setXML:XML;
      
      public static var card_ActivityXML:XML;
      
      public static var fashionPrizeXML:XML;
      
      public static var formationCachet:Object;
      
      public static var petRoomXML:XML;
      
      public static var copetRoomXml:XML;
      
      public static var pet_skill_up:Object;
      
      public static var pet_desc:XML;
      
      public static var tuitu:XML;
      
      public static var tuitu_army:XML;
      
      public static var tuitu_big:XML;
      
      public static var tuitu_fightLevel:XML;
      
      public static var tuitu_hero:XML;
      
      public static var tuitu_reward:XML;
      
      public static var randomboss:XML;
      
      public static var randombossprize:XML;
      
      public static var randombossteam:XML;
      
      public static var boatBattle:XML;
      
      public static var boatBattle_army:XML;
      
      public static var boatBattle_customs:XML;
      
      public static var boatBattle_recruit:XML;
      
      public static var boatBattle_shop:XML;
      
      public static var boatBattle_hero:XML;
      
      public static var answerAct:XML;
      
      public static var answerPrize:XML;
      
      public static var questionsXml:XML;
      
      public static var npctreasureXml:XML;
      
      public static var balckBoatXml:XML;
      
      public static var balckRewardXml:XML;
      
      public static var townClickIconConfig:XML;
      
      public static var roulette:XML;
      
      public static var groupWorship:XML;
      
      public static var chrismasWelfare:XML;
      
      public static var teamConquest:XML;
      
      public static var teamConquestContent:XML;
      
      public static var pet_room:XML;
      
      public static var prestigeRoulette:XML;
      
      public static var mountsRidingHash:Object;
      
      public static var manlyPropertyXML:XML;
      
      public static var manlyHeroXML:XML;
      
      public static var domineer:XML;
      
      public static var domineer_scene:XML;
      
      public static var secondRechargeXML:XML;
      
      public static var valuereturn:XML;
      
      public static var mountsInfo:MountInfo;
      
      public static var LuckyPointer:XML;
      
      public static var LuckyPointer_reward:XML;
      
      public static var preferenceShopXML:XML;
      
      public static var preferenceItemXML:XML;
      
      public static var preferenceRewardXML:XML;
      
      public static var worldBoat:XML;
      
      public static var worldBoat_reward:XML;
      
      public static var worldBoat_shop:XML;
      
      public static var worldBoat_win_streak:XML;
      
      public static var worldBoatWar:XML;
      
      public static var worldNeptune:XML;
      
      public static var worldBoatHelp:XML;
      
      public static var wantedActXml:XML;
      
      public static var wantedRewardXml:XML;
      
      public static var wantedListXml:XML;
      
      public static var arena:XML;
      
      public static var worldNeptuneValue:XML;
      
      public static var HappyBigWheel:XML;
      
      public static var HappyBigWheelReward:XML;
      
      public static var ScratchXml:XML;
      
      public static var fruitCreate:XML;
      
      public static var ScratchRewardXml:XML;
      
      public static var unionSkillXml:XML;
      
      public static var domineerLeaderXml:XML;
      
      public static var unionShopXml:XML;
      
      public static var powerballXml:XML;
      
      public static var unionShopLevelXml:XML;
      
      public static var integralBackXml:XML;
      
      public static var elementExchangeXml:XML;
      
      public static var elementGameXml:XML;
      
      public static var elementContentXml:XML;
      
      public static var collectionWordXml:XML;
      
      public static var collectionRewardsXml:XML;
      
      public static var task_activityXML:XML;
      
      public static var task_activity_infoXML:XML;
      
      public static var strongWorldShopXml:XML;
      
      public static var strongWorldXml:XML;
      
      public static var weekCardXml:XML;
      
      public static var heroTalentXml:XML;
      
      public static var heroTalentUpXml:XML;
      
      public static var strongWorldRankXml:XML;
      
      public static var blackShopXml:XML;
      
      public static var blackShopGoodsXml:XML;
      
      public static var daimonapple_fuse:XML;
      
      public static var zaohunXml:XML;
      
      public static var daimonapple_split:XML;
      
      public static var roleChange:XML;
      
      public static var role_change_item:XML;
      
      public static var mounts_Reward:XML;
      
      public static var underGroundXml:XML;
      
      public static var underGroundItemXml:XML;
      
      public static var prestigeSalaryXml:XML;
      
      public static var mountain_challengeXml:XML;
      
      public static var mountain_shopXml:XML;
      
      public static var mountain_battle_conditionXml:XML;
      
      public static var geniusXml:XML;
      
      public static var geniusSkillXml:XML;
      
      public static var geniusStoreXml:XML;
      
      public static var genius_extra_propertyXml:XML;
      
      public static var genius_searching_rewardXml:XML;
      
      public static var conquest_challengeXml:XML;
      
      public static var peakFight:XML;
      
      public static var peak_honor_shop:XML;
      
      public static var twentyone_lucky:XML;
      
      public static var twentyone_shop:XML;
      
      public static var trainHeroRoomXml:XML;
      
      public static var redpaperXml:XML;
      
      public static var pertner_challenge:XML;
      
      public static var pertner_reward:XML;
      
      public static var pertner_shop:XML;
      
      public static var pertner_state:XML;
      
      public static var pertner_team:XML;
      
      private static var xmlReader:XmlReader = new XmlReader();
      
      public static var isRelease:Boolean = false;
      
      public static var xmlPackageUrl:String = "xmls/{0}xmls.txt";
      
      public static var talkConf:Object = {};
      
      public function XmlManager()
      {
         super();
      }
      
      public static function getList() : Array
      {
         var _loc1_:Array = ["sellers","goods","itemconfig","role","action","npc","module","teleport","task","chapter","affix","formation","st_lv_cost","gemCompose","reinforce_fee","heroes","monsters","jiu_guan","skill","buffer","giftlevel","pet","pet_skill","roomconfig","cabinUpgradeCost","copy","army","team","copy_choose","copy_chain","town","port","worldres","worldResConfig","res","question","tiaojiao_shijian","level_up_exp","kitchen","dish","cook_lv","explore","exploreAccum","camp","copy_team","elitecopy","herocopy","face","talks_event","talksData","worldResBattleTimeConfig","battleBackGround","roleModelConfig","vipDesc","battleTalk","arena_reward","donategold","boat","npcheader","auto_atk","vip","guildScience","emblem","sci_tech","speedConfig","copyPrize","prize","temp_msg_content","exit","artificer","smelting","treasure","treasure_level","treasureConfig","salary","tan_suo","daytask","integraltask","zhuanzhibiao","achievementParentType","achievementSubType","achieve","zhuanshengbiao","openterm"
         ,"activity","mail","bossInspire","worldboss","title","online_gift","online_reward_lib","sign","guide","teamconfig","valuablebook","recharge","open_prize","townnpc","campAttackPos","potentiality","duihuan","good_will","haogan_exp","goodwilltypeitem","exchange","active_degree","active_prize","exploreIntro","smeltIntro","xiaofei_leiji","leitaisai","juhun","gonggao","leitai_jiangli","yingxiong_zhuanzhi","jierihuodong_jiangli","jierihuodong","taojin","vipSalary","charging_reward","configActivityTime","hefu_activity","vipchongzhi","equipment_up","material_exchange","trayMain","trayDower","stars","starexp","stargift","starstone","starattri","all_blue","tishishezhi","portresaddtime","jieri_shop","huodong_jifen","pet_growup","petchatTips","group_battle","top_limit","honor_shop","win_streak","group_battle_ranking","gemExp","conquest","group_exchange","worship","guildconquestContent","conquestContent","npcboat","festival_reward","Speaker","avatar","dig_active","dig_drop","npc_pirate","npc_res","elves_level"
         ,"elves_function","cachet","prison","prison_big","prison_small","abyss_enemyanchorPoint","ernie","ernie_reward","copyNeedMonsterConf","abyss_user","abyss_army","abyss_copy","abyss_enemyanchor","abyss_room","abyss_teleport","abyss_trigger","abyss_card","abyss_question","abyss_enemyanchorPoint","card_config","card_name","card_hero","ernie","ernie_reward","card_exchange","monster_teml_copyNeedNot","cardContent","oldPlayerReturn","daimonapple_reward","daimonapple_lv","daimonapple","donation_exchange","treeContent","treechatTips","dress_strength","experiencelevelup","gemExchange","gem_up","gem_jifen","signDay","growReward","gemupContent","crystal","crystal_reward","equipGildCost","crystalContent","discount_activity","discount_goods","summer_online_prize","name_exchange","guildConquest","layIn","foundation","card_set","card_activity","blood","blood_exchange","blood_ponits","blood_properties","blood_role_img","formationCachet","fashionprize","tuitu","tuitu_army","tuitu_big","tuitu_fightLevel","tuitu_hero"
         ,"tuitu_reward","pet_skill_up","pet_illustrations","pet_illustrations_Content","randomboss","randombossprize","randombossteam","answer_activity","answer_prize","questions","npctreasure","blackpearl_activity","blackpearl_reward","boatBattle","boatBattle_army","boatBattle_customs","boatBattle_recruit","boatBattle_shop","cardguess_activity","cardguess_reward","cardguess_series","obtActivity","boatBattle_hero","boatBattle_help","TownClickIconConfig","roulette","treasureSuit","cruise","cruiseAnswer","cruiseMap","imprintQuality","cruiseContent","teamConquest","groupWorship","chrismasWelfare","teamConquestContent","prestige_roulette","mountsRiding","domineer_hero","domineer_property","domineer","domineer_scene","pet_room","pet_reproduce","payAgainreward","mounts_riding","starfish","palace","palaceBig","seaSoul","mounts","seaSoulhelp","tehuishop","tehuishop_item","tehuishop_reward","valuereturn","LuckyPointer","LuckyPointer_reward","petattached_illustrations","dayWorship","worldBoat","worldBoat_reward"
         ,"worldBoat_shop","worldBoat_win_streak","worldBoatWar","worldNeptune","petattached_illustrations_Content","worldBoatWar_Content","HorseDecorationItem","HorseDecorationLevel","HorseDecorationSuit","HorseContent","bounty_reward","bounty","bounty_operation","arena","arena_shop","arena_prize","HorseDecorationStar","win_streak_arena","arena_content","turntable","turntable_reward","worldNeptuneValue","boatBattle_heroesId","Scratch","Scratch_reward","guildboss_skill","daimonapple_rebirth","guildboss","guildboss_levelreward","guildboss_damgreward","gulidboss_monster","guildbossContent","guildboss_team","domineer_leader","allblue_darkgoldequip","allblue_levelup","allblue_collect","guild_shop","guild_level","guaguale","guaguale_shop","point_back","element_exchange","element","element_game","elementContent","composite_item","collection_words","collection_rewards","strongWorld_shop","strongWorld","week_rewards","task_activity_info","task_activity","heros_talent","strongWorld_paihang","heros_talent_up"
         ,"black_market","black_market_goods","zaohun","daimonapple_split","daimonapple_fuse","sale","sale_item","role_change","role_change_item","mounts_Reward","prestige_salary","mountain_challenge","mountain_shop","mountain_battle_condition","genius","genius_skill","genius_store","genius_extra_property","genius_searching_reward","genius_chatTips","peak_fight_content","peak_fight","conquest_challenge","peak_honor_shop","twentyone_lucky","twentyone_shop","train_room","redpaper","mountain_second_challenge","mountain_second_reward","mountain_second_shop","mountain_second_state","mountain_second_team"];
         if(Environment.loadingParams.xmlUrl != null && Environment.loadingParams.xmlUrl != "")
         {
            xmlPackageUrl = StringUtil.substitute(xmlPackageUrl,Environment.loadingParams.xmlUrl);
         }
         else
         {
            xmlPackageUrl = StringUtil.substitute(xmlPackageUrl,"");
         }
         return xmlReader.getXmlFileList(_loc1_,xmlPackageUrl,isRelease);
      }
      
      public static function getXmlUrl(param1:String) : String
      {
         return UrlManager.getXmlUrl(param1);
      }
      
      public static function getXml(param1:String) : XML
      {
         return xmlReader.getXml(param1);
      }
      
      public static function clearXml(param1:String) : void
      {
         xmlReader.clearXml(param1);
      }
      
      public static function initXmlToObj(param1:XML, param2:String) : Object
      {
         var _loc4_:XML = null;
         var _loc3_:Object = new Object();
         for each(_loc4_ in param1.elements())
         {
            _loc3_[_loc4_[param2]] = _loc4_;
         }
         return _loc3_;
      }
      
      public static function initXmlToDictionary(param1:XML, param2:String) : Dictionary
      {
         var _loc4_:XML = null;
         var _loc3_:Dictionary = new Dictionary();
         for each(_loc4_ in param1.elements())
         {
            _loc3_[int(_loc4_[param2])] = _loc4_;
         }
         return _loc3_;
      }
      
      public static function initXmlToObjForKeyInt(param1:XML, param2:String) : Object
      {
         var _loc4_:XML = null;
         var _loc3_:Object = new Object();
         for each(_loc4_ in param1.elements())
         {
            _loc3_[_loc4_[param2]] = _loc4_;
         }
         return _loc3_;
      }
      
      public static function initXML() : void
      {
         xmlReader.initData();
         goodsConf = getXml("goods");
         sellersConf = getXml("sellers");
         itemsConf = getXml("itemconfig");
         affixConf = getXml("affix");
         chapter = initXmlToObj(getXml("chapter"),"@id");
         roleConf = getXml("role");
         roleConfHash = initXmlToObj(roleConf,"@id");
         actionConf = initXmlToObj(getXml("action"),"@id");
         npcConf = initXmlToObj(getXml("npc"),"@id");
         teleportConf = getXml("teleport");
         taskConf = initXmlToObj(getXml("task"),"@taskId");
         worldresConf = initXmlToObj(getXml("worldres"),"@resId");
         townConf = initXmlToObj(getXml("town"),"@townId");
         seaPortConf = initXmlToObj(getXml("port"),"@portId");
         gemCompose = getXml("gemCompose");
         strengthen = getXml("reinforce_fee");
         heroTemplete = getXml("heroes");
         pet = getXml("pet");
         petHash = initXmlToObj(pet,"@id");
         room = getXml("roomconfig");
         petSkill = getXml("pet_skill");
         monstersTemplete = getXml("monster_teml_copyNeedNot");
         monstersData = getXml("monsters");
         copyConf = getXml("copy");
         armyConf = getXml("army");
         teamConf = getXml("team");
         copyChainConf = getXml("copy_chain");
         copyChooserConf = getXml("copy_choose");
         copyHookOnConf = getXml("auto_atk");
         resConf = initXmlToObj(getXml("res"),"@id");
         questionData = getXml("question");
         trainVassalProject = getXml("tiaojiao_shijian");
         dishConf = initXmlToObj(getXml("dish"),"@id");
         kitchen = getXml("kitchen");
         cookUpgrade = getXml("cook_lv");
         exploreInfo = getXml("explore");
         exploreAccum = getXml("exploreAccum");
         campXml = getXml("camp");
         prestigeHerosConf = getXml("jiu_guan");
         cabinUpgradeCost = getXml("cabinUpgradeCost");
         upgradeData = getXml("level_up_exp");
         copyTeamConf = getXml("copy_team");
         eliteCopyConf = getXml("elitecopy");
         heroCopyConf = getXml("herocopy");
         unionEmblem = getXml("emblem");
         talkEventConf = getXml("talks_event");
         talksDataConf = getXml("talksData");
         worldResBattleTimeConf = getXml("worldResBattleTimeConfig");
         donateConf = getXml("donategold");
         worldResXMLConf = getXml("worldres");
         npcheaderXml = getXml("npcheader");
         vipConfing = getXml("vip");
         exitConf = getXml("exit");
         speedupConfing = getXml("speedConfig");
         costConf = getXml("st_lv_cost");
         sci_techConf = getXml("sci_tech");
         copyPrize = getXml("copyPrize");
         copyPrizeType = getXml("prize");
         temp_msg_content = initXmlToObj(getXml("temp_msg_content"),"@id");
         smeltConf = getXml("smelting");
         artisonConf = getXml("artificer");
         treasureConfig = getXml("treasureConfig");
         treasureLevel = getXml("treasure_level");
         treasure = getXml("treasure");
         skill = getXml("skill");
         buffer = getXml("buffer");
         heroGiftLevel = getXml("giftlevel");
         opentermConf = getXml("openterm");
         gemExplore = getXml("tan_suo");
         worldBossConf = getXml("worldboss");
         worldBossInspireConf = getXml("bossInspire");
         dayTaskConf = initXmlToObj(getXml("daytask"),"@taskid");
         integraltaskConf = getXml("integraltask");
         zhuanzhiConf = getXml("zhuanzhibiao");
         achievementParentType = getXml("achievementParentType");
         achievementSubType = getXml("achievementSubType");
         achieve = getXml("achieve");
         rebirth = getXml("zhuanshengbiao");
         activityXML = getXml("activity");
         mailXML = getXml("mail");
         titleXML = getXml("title");
         worldResConfig = getXml("worldResConfig");
         battleBackGround = getXml("battleBackGround");
         roleModelConfig = getXml("roleModelConfig");
         gift = initXmlToObj(getXml("online_gift"),"@id");
         giftPrize = initXmlToObj(getXml("online_reward_lib"),"@id");
         signXML = getXml("sign");
         guideXMl = getXml("guide");
         vipDescXML = getXml("vipDesc");
         teamConfigXML = getXml("teamconfig");
         battletalk = getXml("battleTalk");
         arenaReward = getXml("arena_reward");
         unionEmblemHash = initXmlToObj(getXml("emblem"),"@id");
         valuableBook = getXml("valuablebook");
         rechargeInfo = getXml("recharge");
         ActiveStatistics = getXml("active_degree");
         activePrize = getXml("active_prize");
         campAttackPos = getXml("campAttackPos");
         open_prize = getXml("open_prize");
         duihuan = getXml("duihuan");
         preciouseLevelPropertyList = getXml("good_will");
         preciouseExp = getXml("haogan_exp");
         goodWillTypeItem = getXml("goodwilltypeitem");
         xiaofei_leiji_xml = getXml("xiaofei_leiji");
         exploreIntro = getXml("exploreIntro");
         smeltIntro = getXml("smeltIntro");
         trayMain = XmlManager.getXml("trayMain");
         trayDower = XmlManager.getXml("trayDower");
         starts = XmlManager.getXml("stars");
         starexp = XmlManager.getXml("starexp");
         stargift = XmlManager.getXml("stargift");
         starstone = XmlManager.getXml("starstone");
         starattri = XmlManager.getXml("starattri");
         soulTransferConfig = getXml("yingxiong_zhuanzhi");
         juhunXML = getXml("juhun");
         huoodngjiangli = getXml("jierihuodong_jiangli");
         taojinXml = getXml("taojin");
         jierihuodongXML = getXml("jierihuodong");
         gemExchange = getXml("gemExchange");
         hefu_activity = getXml("hefu_activity");
         vipPrivilegeXml = getXml("vipchongzhi");
         allBlue = getXml("all_blue");
         portresaddtime = getXml("portresaddtime");
         jieri_shop = getXml("jieri_shop");
         huodong_jifen = getXml("huodong_jifen");
         pirateBattle = getXml("group_battle");
         topLimit = getXml("top_limit");
         honourShop = getXml("honor_shop");
         win_streak = getXml("win_streak");
         group_battle_ranking = getXml("group_battle_ranking");
         gemExp = getXml("gemExp");
         worship = getXml("worship");
         speaker = getXml("Speaker");
         group_exchange = getXml("group_exchange");
         elves_level = getXml("elves_level");
         elves_function = getXml("elves_function");
         avatar = getXml("avatar");
         avatarInfo = new AvatarInfo(avatar);
         dig_active = getXml("dig_active");
         dig_drop = getXml("dig_drop");
         npc_pirate = getXml("npc_pirate");
         npc_res = getXml("npc_res");
         prison = getXml("prison");
         prisonBig = getXml("prison_big");
         prisonSmall = getXml("prison_small");
         abyss_user = getXml("abyss_user");
         abyss_army = getXml("abyss_army");
         abyss_armyHash = initXmlToObj(abyss_army,"@id");
         abyss_copy = getXml("abyss_copy");
         abyss_copyHash = initXmlToObj(abyss_copy,"@id");
         abyss_enemyanchor = getXml("abyss_enemyanchor");
         abyss_enemyanchorHash = initXmlToObj(abyss_enemyanchor,"@id");
         abyss_room = getXml("abyss_room");
         abyss_roomHash = initXmlToObj(abyss_room,"@id");
         abyssRoomElementsInfo = new AbyssRoomElementsInfo(abyss_room);
         abyss_Teleport = getXml("abyss_teleport");
         abyss_TeleportHash = initXmlToObj(abyss_Teleport,"@id");
         abyss_trigger = getXml("abyss_trigger");
         abyss_triggerHash = initXmlToObj(abyss_trigger,"@id");
         abyss_card = getXml("abyss_card");
         abyss_question = getXml("abyss_question");
         abyss_enemyanchorPoint = initXmlToObj(getXml("abyss_enemyanchorPoint"),"@id");
         ernie = getXml("ernie");
         ernie_reward = getXml("ernie_reward");
         copyNeedMonsterConf = new CopyNeedMonsterMaping(getXml("copyNeedMonsterConf"));
         cardXML = getXml("card_config");
         cardName = getXml("card_name");
         cardHeroXML = getXml("card_hero");
         fashionStrength = getXml("dress_strength");
         crystalXML = getXml("crystal");
         crystal_rewardXML = getXml("crystal_reward");
         crystalContentXML = getXml("crystalContent");
         discount_activity = getXml("discount_activity");
         discount_goods = getXml("discount_goods");
         summer_online_prize = getXml("summer_online_prize");
         nameChangeXML = getXml("name_exchange");
         layIn = getXml("layIn");
         foundation = getXml("foundation");
         card_setXML = getXml("card_set");
         card_ActivityXML = getXml("card_activity");
         blood = getXml("blood");
         blood_exchange = getXml("blood_exchange");
         blood_ponits = getXml("blood_ponits");
         blood_properties = getXml("blood_properties");
         blood_role_img = getXml("blood_role_img");
         fashionPrizeXML = getXml("fashionprize");
         formationCachet = initXmlToObj(getXml("formationCachet"),"@id");
         petRoomXML = getXml("pet_illustrations");
         pet_skill_up = initXmlToObj(getXml("pet_skill_up"),"@petId");
         pet_desc = getXml("pet_illustrations_Content");
         tuitu = getXml("tuitu");
         tuitu_army = getXml("tuitu_army");
         tuitu_big = getXml("tuitu_big");
         tuitu_fightLevel = getXml("tuitu_fightLevel");
         tuitu_hero = getXml("tuitu_hero");
         tuitu_reward = getXml("tuitu_reward");
         randomboss = getXml("randomboss");
         randombossprize = getXml("randombossprize");
         randombossteam = getXml("randombossteam");
         pet_room = getXml("pet_room");
         answerAct = getXml("answer_activity");
         answerPrize = getXml("answer_prize");
         questionsXml = getXml("questions");
         npctreasureXml = getXml("npctreasure");
         balckBoatXml = getXml("blackpearl_activity");
         balckRewardXml = getXml("blackpearl_reward");
         boatBattle = getXml("boatBattle");
         boatBattle_army = getXml("boatBattle_army");
         boatBattle_customs = getXml("boatBattle_customs");
         boatBattle_recruit = getXml("boatBattle_recruit");
         boatBattle_shop = getXml("boatBattle_shop");
         boatBattle_hero = getXml("boatBattle_hero");
         roulette = getXml("roulette");
         townClickIconConfig = getXml("TownClickIconConfig");
         groupWorship = getXml("groupWorship");
         chrismasWelfare = getXml("chrismasWelfare");
         teamConquest = getXml("teamConquest");
         teamConquestContent = getXml("teamConquestContent");
         prestigeRoulette = getXml("prestige_roulette");
         mountsRidingHash = initXmlToObj(getXml("mountsRiding"),"@id");
         pet_reproduce = getXml("pet_reproduce");
         manlyHeroXML = getXml("domineer_hero");
         manlyPropertyXML = getXml("domineer_property");
         domineer = getXml("domineer");
         domineer_scene = getXml("domineer_scene");
         secondRechargeXML = getXml("payAgainreward");
         mountsInfo = new MountInfo(getXml("mounts"));
         preferenceShopXML = getXml("tehuishop");
         preferenceItemXML = getXml("tehuishop_item");
         preferenceRewardXML = getXml("tehuishop_reward");
         valuereturn = getXml("valuereturn");
         LuckyPointer = getXml("LuckyPointer");
         LuckyPointer_reward = getXml("LuckyPointer_reward");
         worldBoat = getXml("worldBoat");
         worldBoat_reward = getXml("worldBoat_reward");
         worldBoat_shop = getXml("worldBoat_shop");
         worldBoat_win_streak = getXml("worldBoat_win_streak");
         worldBoatWar = getXml("worldBoatWar");
         worldNeptune = getXml("worldNeptune");
         copetRoomXml = getXml("petattached_illustrations");
         worldBoatHelp = getXml("worldBoatWar_Content");
         wantedActXml = getXml("bounty");
         wantedListXml = getXml("bounty_operation");
         wantedRewardXml = getXml("bounty_reward");
         arena = getXml("arena");
         worldNeptuneValue = getXml("worldNeptuneValue");
         HappyBigWheel = getXml("turntable");
         HappyBigWheelReward = getXml("turntable_reward");
         ScratchXml = getXml("Scratch");
         ScratchRewardXml = getXml("Scratch_reward");
         fruitCreate = getXml("daimonapple_rebirth");
         unionSkillXml = getXml("guildboss_skill");
         domineerLeaderXml = getXml("domineer_leader");
         unionShopXml = getXml("guild_shop");
         unionShopLevelXml = getXml("guild_level");
         integralBackXml = getXml("point_back");
         powerballXml = getXml("guaguale");
         elementExchangeXml = getXml("element_exchange");
         elementGameXml = getXml("element_game");
         elementContentXml = getXml("elementContent");
         collectionWordXml = getXml("collection_words");
         collectionRewardsXml = getXml("collection_rewards");
         task_activity_infoXML = getXml("task_activity_info");
         task_activityXML = getXml("task_activity");
         strongWorldShopXml = getXml("strongWorld_shop");
         strongWorldXml = getXml("strongWorld");
         weekCardXml = getXml("week_rewards");
         heroTalentXml = getXml("heros_talent");
         strongWorldRankXml = getXml("strongWorld_paihang");
         heroTalentUpXml = getXml("heros_talent_up");
         blackShopXml = getXml("black_market");
         blackShopGoodsXml = getXml("black_market_goods");
         daimonapple_fuse = getXml("daimonapple_fuse");
         zaohunXml = getXml("zaohun");
         daimonapple_split = getXml("daimonapple_split");
         roleChange = getXml("role_change");
         role_change_item = getXml("role_change_item");
         mounts_Reward = getXml("mounts_Reward");
         underGroundXml = getXml("sale");
         underGroundItemXml = getXml("sale_item");
         prestigeSalaryXml = getXml("prestige_salary");
         mountain_challengeXml = getXml("mountain_challenge");
         mountain_shopXml = getXml("mountain_shop");
         mountain_battle_conditionXml = getXml("mountain_battle_condition");
         geniusXml = getXml("genius");
         geniusSkillXml = getXml("genius_skill");
         geniusStoreXml = getXml("genius_store");
         genius_extra_propertyXml = getXml("genius_extra_property");
         genius_searching_rewardXml = getXml("genius_searching_reward");
         conquest_challengeXml = getXml("conquest_challenge");
         peakFight = getXml("peak_fight");
         peak_honor_shop = getXml("peak_honor_shop");
         twentyone_lucky = getXml("twentyone_lucky");
         twentyone_shop = getXml("twentyone_shop");
         trainHeroRoomXml = getXml("train_room");
         redpaperXml = getXml("redpaper");
         pertner_challenge = getXml("mountain_second_challenge");
         pertner_reward = getXml("mountain_second_reward");
         pertner_shop = getXml("mountain_second_shop");
         pertner_state = getXml("mountain_second_state");
         pertner_team = getXml("mountain_second_team");
      }
   }
}

