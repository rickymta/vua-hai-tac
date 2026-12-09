package manlymodule.mvc.model
{
   import game.data.MainData;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import manlymodule.mvc.model.vo.DataVO;
   import manlymodule.mvc.model.vo.IslandVO;
   import manlymodule.mvc.view.utils.GL;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class DataProxy extends Proxy implements IProxy
   {
      
      public static const NAME:String = "manlymodule.mvc.model.DataProxy";
      
      private var _dataVO:DataVO;
      
      public function DataProxy()
      {
         super(NAME);
      }
      
      override public function onRegister() : void
      {
         this._dataVO = new DataVO();
      }
      
      public function dataCommonReady() : void
      {
         this._xmlConfig();
      }
      
      private function _xmlConfig() : void
      {
         var vip:int;
         var xmlList:XMLList = null;
         var start:int = 0;
         var end:int = 0;
         var i:int = 0;
         var island:IslandVO = null;
         var node:XML = XmlManager.domineer.children()[0];
         this._dataVO.bellyCost = int(node.@bellyCost);
         this._dataVO.goldCost = String(node.@goldCost).split("|");
         this._dataVO.baqizhishuRatio = int(node.@baqizhishuRatio);
         this._dataVO.help = String(node.@help).replace(/\\n/g,"\n");
         this._dataVO.okIslandLevel = int(node.@showlevel);
         this._dataVO.hpEX = int(node.@bonus);
         this._dataVO.xiuluoEX = int(node.@addBonus);
         this._dataVO.bellyTimesAdd = int(node.@bellyTime);
         this._dataVO.bellyTimesMax = int(XmlManager.topLimit.children().(@id == 13)[0].@topLimit);
         this._dataVO.islands = new Vector.<IslandVO>();
         xmlList = XmlManager.domineer_scene.children();
         start = 7;
         end = this._dataVO.islandNum - 1;
         if(start > end)
         {
            start = end;
         }
         i = 7;
         while(i > -1)
         {
            if(MainData.getInstance().manlyData.manlyLv == 0)
            {
               node = xmlList[i];
            }
            else
            {
               node = xmlList[i + 8];
            }
            island = new IslandVO();
            island.id = i + 1;
            island.name = String(node.@name);
            island.description = String(node.@description);
            island.bossURL = "copy/copyAssets/models/" + String(node.@bossid) + ".swf";
            island.iconURL = "bitmaps/ManlyModule/ManlyModuleLandSmall" + i + ".png";
            this._dataVO.islands.unshift(island);
            i--;
         }
         vip = int(MainData.getInstance().userData.vip);
         node = XmlManager.vipConfing.children().(@level == vip)[0];
         this._dataVO.goldTimesMax = int(node.@domineerGoldfree);
         (facade.retrieveProxy(ServiceProxy.NAME) as ServiceProxy).info();
      }
      
      public function info(param1:Object) : void
      {
         this._dataVO.reward = [];
         this._dataVO.fly = [];
         var _loc2_:int = int(param1.hakiInfo.arenaId);
         if(MainData.getInstance().manlyData.manlyLv != 0)
         {
            _loc2_ -= 8;
         }
         if(_loc2_ > this._dataVO.islands.length)
         {
            _loc2_ = int(this._dataVO.islands.length);
         }
         this._dataVO.old = this._dataVO.now = this._dataVO.islands[_loc2_ - 1];
         this._dataVO.attackChange = this._dataVO.attack = param1.hakiInfo.attack;
         this._dataVO.defenseChange = this._dataVO.defense = param1.hakiInfo.defense;
         this._dataVO.hpChange = this._dataVO.hp = param1.hakiInfo.hp;
         this._dataVO.terrior = this._dataVO.terriorChange = param1.hakiInfo.master;
         this._dataVO.sawluChange = this._dataVO.sawlu = param1.hakiInfo.xiuluo;
         this._dataVO.bellyTimesLast = param1.bellyTimes;
         this._dataVO.goldTimes = param1.goldTimes;
         sendNotification(NoticeConst.MUTEX_IS_LIVE_FALSE_SCENE_DATA_READY);
         sendNotification(NoticeConst.REFRESH_PRO_VALUE);
      }
      
      public function addProperty() : void
      {
         this._dataVO.attack = this._dataVO.attackChange;
         this._dataVO.defense = this._dataVO.defenseChange;
         this._dataVO.hp = this._dataVO.hpChange;
         this._dataVO.terrior = this._dataVO.terriorChange;
         this._dataVO.sawlu = this._dataVO.sawluChange;
      }
      
      public function trial(param1:Object, param2:int, param3:int, param4:int = 1) : void
      {
         var _loc5_:int = int(param1.arenaId);
         if(MainData.getInstance().manlyData.manlyLv != 0)
         {
            _loc5_ -= 8;
         }
         if(_loc5_ > this._dataVO.islands.length)
         {
            _loc5_ = int(this._dataVO.islands.length);
         }
         var _loc6_:String = "";
         if(param2 == 1)
         {
            MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num - param3;
            this._dataVO.bellyTimesLast -= param4;
         }
         else if(param2 == 5)
         {
            MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num - param3;
            this._dataVO.bellyTimesLast -= param4;
         }
         else
         {
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - param3;
            this._dataVO.goldTimes += param4;
         }
         this._dataVO.now = this._dataVO.islands[_loc5_ - 1];
         if(param2 > 2)
         {
            _loc6_ += StringUtil.substitute(GL.MANLYMODULE12,param1.winCount,param1.loseCount);
            this._dataVO.win = param1.winCount;
            this._dataVO.lose = param1.loseCount;
         }
         else if(param1.isWin == "win")
         {
            _loc6_ += GL.MANLYMODULE10;
         }
         else
         {
            _loc6_ += GL.MANLYMODULE11;
         }
         var _loc7_:Array = [];
         if(int(param1.attack))
         {
            _loc6_ += GL.MANLYMODULE2 + " +" + param1.attack + "\n";
            this._dataVO.attack += int(param1.attack);
            this._dataVO.attackChange = this._dataVO.attack;
            _loc7_.push([0,param1.attack]);
         }
         if(int(param1.defense))
         {
            _loc6_ += GL.MANLYMODULE3 + " +" + param1.defense + "\n";
            this._dataVO.defense += int(param1.defense);
            this._dataVO.defenseChange = this._dataVO.defense;
            _loc7_.push([1,param1.defense]);
         }
         if(int(param1.hp))
         {
            _loc6_ += GL.MANLYMODULE4 + " +" + param1.hp + "\n";
            this._dataVO.hp += int(param1.hp);
            this._dataVO.hpChange = this._dataVO.hp;
            _loc7_.push([2,param1.hp]);
         }
         if(int(param1.xiuluo))
         {
            _loc6_ += GL.MANLYSAWLUTXT + " +" + param1.xiuluo + "\n";
            this._dataVO.sawlu += int(param1.xiuluo);
            this._dataVO.sawluChange = this._dataVO.sawlu;
            _loc7_.push([3,param1.xiuluo]);
         }
         this._dataVO.fly.push(_loc7_);
         if(param2 < 3)
         {
            this._dataVO.reward.push(_loc6_);
         }
         sendNotification(NoticeConst.MANLY_TRIAL,param2);
      }
      
      public function goldTimesLast() : int
      {
         var _loc1_:int = this._dataVO.goldTimesMax - this._dataVO.goldTimes;
         if(_loc1_ < 0)
         {
            _loc1_ = 0;
         }
         return _loc1_;
      }
      
      public function goldCost(param1:int = 1) : int
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         this._dataVO.gold = 0;
         var _loc2_:* = int(param1 - 1);
         while(_loc2_ > -1)
         {
            _loc3_ = this._dataVO.goldCost.length - 1;
            _loc4_ = int(this._dataVO.goldCost[_loc3_]);
            _loc5_ = this._dataVO.goldTimes + _loc2_;
            if(_loc5_ < _loc3_)
            {
               _loc4_ = int(this._dataVO.goldCost[_loc5_]);
            }
            this._dataVO.gold += _loc4_;
            _loc2_--;
         }
         return this._dataVO.gold;
      }
      
      public function get dataVO() : DataVO
      {
         return this._dataVO;
      }
   }
}

