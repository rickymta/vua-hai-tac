package game.modules.hero
{
   import game.data.MainData;
   import game.data.group.HeroDataUtil;
   import game.data.group.HeroDetailData;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketDataEvent;
   import game.xmlParsers.upgrade.UpgradeManager;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class HeroDataProxy extends Proxy
   {
      
      public static const NAME:String = "partner.mvc.proxy.HeroDataProxy";
      
      public const TAG_HP:String = "curHp";
      
      public const TAG_ID:String = "hid";
      
      public const TAG_LEVEL:String = "level";
      
      public const TAG_EXP:String = "exp";
      
      public function HeroDataProxy()
      {
         super(NAME);
      }
      
      override public function onRegister() : void
      {
         super.onRegister();
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_HEROES_PRPERTY_UPDATA,this.handleUpdata);
      }
      
      private function handleUpdata(param1:SocketDataEvent) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:Object = null;
         var _loc6_:uint = 0;
         var _loc7_:HeroDetailData = null;
         var _loc8_:int = 0;
         if(param1.error == "ok")
         {
            _loc2_ = param1.data as Array;
            if(Boolean(_loc2_) && _loc2_.length > 0)
            {
               _loc3_ = int(_loc2_.length);
               _loc4_ = 0;
               while(_loc4_ < _loc3_)
               {
                  _loc5_ = _loc2_[_loc4_];
                  _loc6_ = uint(_loc5_[this.TAG_ID]);
                  if(_loc6_ > 0)
                  {
                     _loc7_ = MainData.getInstance().groupData.indexHeroByid(_loc6_);
                     if(_loc7_ != null)
                     {
                        if(_loc5_.hasOwnProperty(this.TAG_HP))
                        {
                           _loc7_.curHp = int(_loc5_[this.TAG_HP]);
                        }
                        if(_loc5_.hasOwnProperty(this.TAG_EXP))
                        {
                           _loc7_.exp = int(_loc5_[this.TAG_EXP]);
                        }
                        if(_loc5_.hasOwnProperty(this.TAG_LEVEL))
                        {
                           _loc8_ = int(_loc5_[this.TAG_LEVEL]);
                           if(_loc8_ != _loc7_.level)
                           {
                              _loc7_.level = _loc8_;
                           }
                        }
                     }
                  }
                  _loc4_++;
               }
            }
         }
      }
      
      public function rebirthHero(param1:int) : void
      {
         var _loc5_:int = 0;
         var _loc2_:HeroDetailData = MainData.getInstance().groupData.getHeroDataByHeroID(param1);
         var _loc3_:int = this.getRebirthLeftExp(param1);
         var _loc4_:int = 2;
         _loc2_.rebirthNum += 1;
         while(true)
         {
            _loc5_ = UpgradeManager.instance.getNeedExpBylevel(HeroDataUtil.getHeroExpListid(_loc2_.htid),_loc4_);
            if(_loc3_ < _loc5_)
            {
               break;
            }
            _loc3_ -= _loc5_;
            _loc4_++;
         }
         _loc2_.level = _loc4_ - 1;
         _loc2_.exp = _loc3_;
         sendNotification(NoticeConst.SC_HERO_REBIRTH,param1);
      }
      
      public function getRebirthLeftExp(param1:int) : int
      {
         var _loc4_:int = 0;
         var _loc5_:* = 0;
         var _loc6_:int = 0;
         var _loc2_:HeroDetailData = MainData.getInstance().groupData.getHeroDataByHeroID(param1);
         var _loc3_:int = this.getReBirthLevel(param1);
         if(_loc2_.level < _loc3_)
         {
            return -100;
         }
         if(_loc2_.level == _loc3_)
         {
            return _loc2_.exp;
         }
         _loc4_ = _loc2_.exp;
         _loc5_ = _loc2_.level;
         while(_loc5_ > _loc3_)
         {
            _loc6_ = UpgradeManager.instance.getNeedExpBylevel(HeroDataUtil.getHeroExpListid(_loc2_.htid),_loc5_);
            _loc4_ += _loc6_;
            _loc5_--;
         }
         return _loc4_;
      }
      
      public function getHeroDataByID(param1:int) : HeroDetailData
      {
         return MainData.getInstance().groupData.getHeroDataByHeroID(param1);
      }
      
      public function getReBirthLevel(param1:int) : int
      {
         var _loc2_:HeroDetailData = MainData.getInstance().groupData.getHeroDataByHeroID(param1);
         return HeroDataUtil.getHeroReBirthRequireLevel(_loc2_.rebirthNum);
      }
      
      public function getReBirthItems(param1:int) : Array
      {
         var _loc2_:HeroDetailData = MainData.getInstance().groupData.getHeroDataByHeroID(param1);
         return HeroDataUtil.getHeroRebirthRequireItems(_loc2_.rebirthNum);
      }
   }
}

