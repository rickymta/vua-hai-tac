package game.modules.user.model
{
   import flash.events.Event;
   import game.data.MainData;
   import game.data.group.HeroDetailData;
   import game.manager.XmlManager;
   import game.modules.user.HeroSoulTansferStringConst;
   import game.modules.user.mediator.HeroListOFriendsPanelMediator;
   import game.modules.user.mediator.HeroesInfoMediator;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.Config;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class SoulTransferProxy extends Proxy
   {
      
      public static const NAME:String = "SoulTransferProxy";
      
      private var _linerConfigHead:HeroSoulTransferConfigData;
      
      private var _freeConfg:Vector.<HeroSoulTransferConfigData>;
      
      private var _freeConfgOfTwo:Vector.<HeroSoulTransferConfigData>;
      
      private var transMap:Object;
      
      private var allHeroes:Vector.<HeroDetailData>;
      
      private const LINER_HEAD_PRE_VALUE:int = 0;
      
      public function SoulTransferProxy()
      {
         super(NAME);
      }
      
      public function ini() : void
      {
         this.regetAllHero();
         this.iniDataFromXML();
         this.iniAllHeroRecriutData();
      }
      
      public function indexHeroSoulTransferConfigData(param1:uint) : HeroSoulTransferConfigData
      {
         return this.transMap[param1];
      }
      
      public function isHeroFreeTransfer(param1:uint) : Boolean
      {
         var _loc2_:HeroSoulTransferConfigData = this.transMap[param1];
         if(_loc2_)
         {
            return _loc2_.preNeedHeroid < this.LINER_HEAD_PRE_VALUE;
         }
         return false;
      }
      
      public function isHeroLinerTransfer(param1:uint) : Boolean
      {
         var _loc2_:HeroSoulTransferConfigData = this.transMap[param1];
         if(_loc2_)
         {
            return _loc2_.preNeedHeroid >= this.LINER_HEAD_PRE_VALUE;
         }
         return false;
      }
      
      public function isHeroCanSoulTransfer(param1:uint) : Boolean
      {
         var _loc2_:HeroSoulTransferConfigData = this.transMap[param1];
         if(_loc2_)
         {
            return true;
         }
         return false;
      }
      
      public function sendSoulTransferToServer(param1:uint, param2:uint, param3:uint) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SOUL_TRANSFER,new SocketCallback(NetConst.CS_SOUL_TRANSFER,[param1,param2,param3]),param1);
      }
      
      public function indexHeroDataByHtid(param1:uint) : HeroDetailData
      {
         var _loc2_:int = int(this.allHeroes.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            if(this.allHeroes[_loc3_].htid == param1)
            {
               return this.allHeroes[_loc3_];
            }
            _loc3_++;
         }
         return null;
      }
      
      public function regetAllHero() : void
      {
         if(this.allHeroes == null)
         {
            this.allHeroes = new Vector.<HeroDetailData>();
         }
         else
         {
            this.allHeroes.length = 0;
         }
         var _loc1_:Array = MainData.getInstance().groupData.list;
         var _loc2_:int = int(_loc1_.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            this.allHeroes.push(_loc1_[_loc3_]);
            _loc3_++;
         }
         var _loc4_:Array = MainData.getInstance().tavernData.recruitHerosList;
         _loc2_ = int(_loc4_.length);
         var _loc5_:int = 0;
         while(_loc5_ < _loc2_)
         {
            this.allHeroes.push(_loc4_[_loc5_]);
            _loc5_++;
         }
      }
      
      public function iniAllHeroRecriutData() : void
      {
         var _loc4_:HeroSoulTransferConfigData = null;
         var _loc1_:Array = MainData.getInstance().heroSoulTransferData.list;
         var _loc2_:uint = _loc1_.length;
         var _loc3_:uint = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = this.transMap[_loc1_[_loc3_]];
            if(_loc4_)
            {
               _loc4_.transfered = true;
            }
            _loc3_++;
         }
      }
      
      private function iniDataFromXML() : void
      {
         var _loc5_:HeroSoulTransferConfigData = null;
         var _loc7_:HeroDetailData = null;
         var _loc8_:HeroSoulTransferConfigData = null;
         this._freeConfg = new Vector.<HeroSoulTransferConfigData>();
         this._freeConfgOfTwo = new Vector.<HeroSoulTransferConfigData>();
         var _loc1_:XML = XmlManager.soulTransferConfig;
         var _loc2_:Vector.<HeroSoulTransferConfigData> = new Vector.<HeroSoulTransferConfigData>();
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         if(_loc1_)
         {
            this.transMap = new Object();
            _loc3_ = _loc1_.children().length();
            _loc4_ = 0;
            while(_loc4_ < _loc3_)
            {
               _loc5_ = new HeroSoulTransferConfigData();
               _loc5_.refresh(_loc1_.children()[_loc4_]);
               if(_loc5_.preNeedHeroid >= this.LINER_HEAD_PRE_VALUE)
               {
                  if(_loc5_.preNeedHeroid == this.LINER_HEAD_PRE_VALUE)
                  {
                     this._linerConfigHead = _loc5_;
                  }
                  _loc2_.push(_loc5_);
               }
               else if(_loc5_.levelOfPage < 2)
               {
                  this._freeConfg.push(_loc5_);
               }
               else
               {
                  this._freeConfgOfTwo.push(_loc5_);
               }
               _loc7_ = this.indexHeroDataByHtid(_loc5_.needHeroTid);
               if(_loc7_)
               {
                  _loc5_.recritedHero = true;
                  if(MainData.getInstance().groupData.hasHeroByHtid(_loc5_.needHeroTid))
                  {
                     _loc5_.inTeam = true;
                  }
               }
               this.transMap[_loc5_.needHeroTid] = _loc5_;
               _loc4_++;
            }
            _loc3_ = int(_loc2_.length);
            var _loc6_:int = 0;
            while(_loc6_ < _loc3_)
            {
               _loc5_ = _loc2_[_loc6_];
               if(_loc5_.preNeedHeroid > this.LINER_HEAD_PRE_VALUE)
               {
                  _loc8_ = this.indexHeroSoulTransferConfigData(_loc5_.preNeedHeroid);
                  if(!_loc8_)
                  {
                     throw new Error("XmlManager.soulTransferConfig配置不正确(阶梯英雄非链状)::bug id : 2012-8-10 17:11:52");
                  }
                  _loc8_.after = _loc5_;
                  _loc5_.pre = _loc8_;
               }
               _loc6_++;
            }
            return;
         }
         throw new Error("XmlManager.soulTransferConfig is null::bug id : 2012-8-10 16:37:30");
      }
      
      override public function onRegister() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_SOUL_TRANSFER,this.handleTransferResult);
      }
      
      override public function onRemove() : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.CS_SOUL_TRANSFER,this.handleTransferResult);
      }
      
      private function handleTransferResult(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:uint = 0;
         var _loc4_:uint = 0;
         var _loc5_:HeroDetailData = null;
         var _loc6_:HeroListOFriendsPanelMediator = null;
         var _loc7_:HeroSoulTransferConfigData = null;
         var _loc8_:uint = 0;
         var _loc9_:uint = 0;
         if(param1.data == "ok")
         {
            _loc2_ = param1.data;
            _loc3_ = uint(param1.callbackParames[0]);
            _loc4_ = uint(param1.callbackParames[1]);
            _loc5_ = MainData.getInstance().groupData.indexHeroByid(_loc3_);
            if(_loc5_)
            {
               _loc5_.soulTransferTo(_loc4_);
            }
            _loc6_ = AppFacade.instance.retrieveMediator(HeroListOFriendsPanelMediator.NAME) as HeroListOFriendsPanelMediator;
            if((Boolean(_loc6_)) && _loc6_.pageInfoADT.selectedHid == _loc3_)
            {
               sendNotification(HeroesInfoMediator.REFRESH_HERO_PREPERTY,MainData.getInstance().groupData.idList[MainData.getInstance().groupData.idList.length - 1]);
            }
            sendNotification(HeroesInfoMediator.REFRESH_HERO_FRIENDS_LIST_KEEP_SELECT);
            MainData.getInstance().heroSoulTransferData.addTransferHero(param1.callbackParames[2]);
            _loc7_ = this.indexHeroSoulTransferConfigData(param1.callbackParames[2]);
            if(_loc7_)
            {
               _loc7_.transfered = true;
               MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num - _loc7_.costBely;
               _loc8_ = _loc7_.costSoul;
               _loc9_ = 0;
               if(_loc7_.soulType == HeroSoulTransferConfigData.SOUL_ICON_TYPE_VIOLET)
               {
                  _loc9_ = uint(MainData.getInstance().userData._purpleSoul);
               }
               else
               {
                  _loc9_ = uint(MainData.getInstance().userData._blueSoul);
               }
               if(_loc8_ > _loc9_)
               {
                  _loc8_ = _loc9_;
                  if(Config.clientDebug)
                  {
                     PopUpCenter.alertWin("Không đủ Hồn");
                  }
               }
               if(_loc7_.soulType == HeroSoulTransferConfigData.SOUL_ICON_TYPE_VIOLET)
               {
                  MainData.getInstance().userData._purpleSoul = MainData.getInstance().userData._purpleSoul - _loc8_;
               }
               else
               {
                  MainData.getInstance().userData._blueSoul = MainData.getInstance().userData._blueSoul - _loc8_;
               }
               MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num - _loc7_.costYueLi;
               this.sendNotification(NoticeConst.UI_SOUL_TRNASFER_REFRESH_MAIN_WINDOW,_loc7_);
               this.sendNotification(NoticeConst.UI_SOUL_TRNASFER_SUCCESS,_loc7_);
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":HeroSoulTansferStringConst.soulTransfer_49,
                  "textFormat":TextFormatLib.greenBig_14px
               });
            }
         }
      }
      
      private function onDataComplete(param1:Event) : void
      {
      }
      
      public function get linerConfigHead() : HeroSoulTransferConfigData
      {
         return this._linerConfigHead;
      }
      
      public function get freeConfg() : Vector.<HeroSoulTransferConfigData>
      {
         return this._freeConfg;
      }
      
      public function get freeConfgOfTwo() : Vector.<HeroSoulTransferConfigData>
      {
         return this._freeConfgOfTwo;
      }
   }
}

