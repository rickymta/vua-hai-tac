package crossTeamModule.crossdeploy.mvc.model
{
   import crossTeamModule.crossdeploy.mvc.model.vo.DataVO;
   import crossTeamModule.crossdeploy.mvc.model.vo.FormationHeroVO;
   import crossTeamModule.crossdeploy.mvc.view.components.ReadySlot;
   import crossTeamModule.utils.GL;
   import crossTeamModule.vo.MemberVO;
   import crossTeamModule.vo.TeamVO;
   import flash.utils.Dictionary;
   import game.data.MainData;
   import game.data.group.HeroDataUtil;
   import game.data.group.HeroDetailData;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class DataProxy extends Proxy implements IProxy
   {
      
      public static const NAME:String = "crossTeamModule.crossdeploy.mvc.model.DataProxy";
      
      private var _dataVO:DataVO;
      
      public function DataProxy()
      {
         super(NAME);
      }
      
      override public function onRegister() : void
      {
         this._dataVO = new DataVO();
         this._dataVO.formationHero = new Dictionary();
         this._dataVO.needHeroMin = 2;
      }
      
      public function team(param1:TeamVO) : void
      {
         var _loc3_:* = 0;
         var _loc4_:MemberVO = null;
         var _loc2_:int = int(param1.members.length);
         if(_loc2_ > 1)
         {
            _loc3_ = int(_loc2_ - 1);
            while(_loc3_ > -1)
            {
               if(param1.members[_loc3_].isSelf)
               {
                  break;
               }
               _loc3_--;
            }
            if(_loc3_)
            {
               _loc4_ = param1.members.splice(_loc3_,1)[0];
               param1.members.unshift(_loc4_);
            }
         }
         this._dataVO.team = param1;
         this._dataVO.isLeader = Boolean(this._dataVO.team.id == MainData.getInstance().userData.uid);
      }
      
      private function _findMemberIndex(param1:int) : int
      {
         var _loc2_:* = int(this._dataVO.team.members.length - 1);
         while(_loc2_ > -1)
         {
            if(this._dataVO.team.members[_loc2_].id == param1)
            {
               return _loc2_;
            }
            _loc2_--;
         }
         return 0;
      }
      
      private function _checkSameHero(param1:Vector.<HeroDetailData>) : String
      {
         var _loc3_:* = 0;
         var _loc4_:* = 0;
         var _loc5_:Vector.<HeroDetailData> = null;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc2_:Vector.<HeroDetailData> = param1;
         _loc3_ = int(this._dataVO.team.members.length - 1);
         while(_loc3_ > 0)
         {
            _loc5_ = this._dataVO.team.members[_loc3_].heros;
            if(_loc5_)
            {
               _loc2_ = _loc2_.concat(_loc5_);
            }
            _loc3_--;
         }
         var _loc8_:int = _loc2_.length - 1;
         if(_loc8_)
         {
            _loc3_ = _loc8_;
            while(_loc3_ > -1)
            {
               _loc4_ = _loc8_;
               while(_loc4_ > -1)
               {
                  if(_loc3_ != _loc4_)
                  {
                     _loc6_ = int(HeroDataUtil.indexHeroModelID(_loc2_[_loc3_].htid));
                     _loc7_ = int(HeroDataUtil.indexHeroModelID(_loc2_[_loc4_].htid));
                     if(!HeroDataUtil.isRoleHero(_loc6_) && _loc6_ == _loc7_)
                     {
                        return GL.NO_REPEAT_HERO_TIP;
                     }
                  }
                  _loc4_--;
               }
               _loc3_--;
            }
         }
         return null;
      }
      
      private function _checkNeedHeroNum(param1:Vector.<ReadySlot>) : String
      {
         var _loc3_:int = 0;
         var _loc4_:HeroDetailData = null;
         this._dataVO.myReadyHeros = new Vector.<HeroDetailData>();
         this._dataVO.myReadyHerosHid = [];
         var _loc2_:int = int(param1.length);
         var _loc5_:int = 0;
         while(_loc5_ < _loc2_)
         {
            _loc4_ = param1[_loc5_].hero;
            if(_loc4_)
            {
               this._dataVO.myReadyHeros[_loc3_] = _loc4_;
               this._dataVO.myReadyHerosHid[_loc3_] = _loc4_.hid;
               _loc3_++;
            }
            _loc5_++;
         }
         if(this._dataVO.myReadyHeros.length < this._dataVO.needHeroMin)
         {
            this._dataVO.myReadyHeros = null;
            this._dataVO.myReadyHerosHid = null;
            return GL.NEED_HERO_NUM_TIP;
         }
         return null;
      }
      
      private function _checkAllReady() : String
      {
         var _loc1_:* = int(this._dataVO.team.members.length - 1);
         while(_loc1_ > 0)
         {
            if(this._dataVO.team.members[_loc1_].heros == null)
            {
               return GL.FORMATION_READY_TIP;
            }
            _loc1_--;
         }
         return null;
      }
      
      public function checkReady(param1:Vector.<ReadySlot>) : String
      {
         var _loc2_:String = null;
         _loc2_ = this._checkNeedHeroNum(param1);
         if(_loc2_ == null)
         {
            _loc2_ = this._checkSameHero(this._dataVO.myReadyHeros);
         }
         return _loc2_;
      }
      
      public function checkFormation(param1:Vector.<ReadySlot>) : String
      {
         var _loc2_:String = null;
         _loc2_ = this._checkNeedHeroNum(param1);
         if(_loc2_ == null)
         {
            _loc2_ = this._checkSameHero(this._dataVO.myReadyHeros);
         }
         if(_loc2_ == null)
         {
            _loc2_ = this._checkAllReady();
         }
         return _loc2_;
      }
      
      public function initFormation() : Array
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:Vector.<HeroDetailData> = null;
         var _loc6_:int = 0;
         var _loc7_:* = 0;
         var _loc1_:Array = [0,0,0,0,0,0,0,0,0];
         var _loc5_:int = int(this._dataVO.team.members.length);
         _loc2_ = 0;
         while(_loc2_ < _loc5_)
         {
            _loc4_ = this._dataVO.team.members[_loc2_].heros;
            if(_loc4_)
            {
               _loc6_ = int(_loc4_.length);
               _loc3_ = 0;
               while(_loc3_ < _loc6_)
               {
                  var _loc8_:Number;
                  _loc1_[_loc8_ = _loc7_++] = _loc4_[_loc3_].hid;
                  _loc3_++;
               }
            }
            _loc2_++;
         }
         return _loc1_;
      }
      
      public function formation(param1:Array) : void
      {
         var _loc2_:int = 0;
         var _loc3_:FormationHeroVO = null;
         if(!this._dataVO.inFormation)
         {
            this._dataVO.inFormation = true;
            sendNotification(NoticeConst.CROSSTEAM_BATTLE_IN_FORMATION);
         }
         this._dataVO.formationHids = param1;
         var _loc4_:int = 0;
         while(_loc4_ < 9)
         {
            if(this._dataVO.formationHids[_loc4_])
            {
               _loc3_ = this._dataVO.formationHero[String(this._dataVO.formationHids[_loc4_])];
               _loc3_.order = ++_loc2_;
            }
            _loc4_++;
         }
         sendNotification(NoticeConst.CROSSTEAM_BATTLE_FORMATION_UPDATE_SC);
      }
      
      public function deployformation(param1:Array, param2:Object, param3:Object) : void
      {
         var _loc4_:int = 0;
         var _loc5_:HeroDetailData = null;
         var _loc6_:FormationHeroVO = null;
         this._dataVO.formationHids = param1;
         var _loc7_:int = 0;
         while(_loc7_ < 9)
         {
            if(this._dataVO.formationHids[_loc7_])
            {
               _loc6_ = this._dataVO.formationHero[String(this._dataVO.formationHids[_loc7_])];
               _loc6_.order = ++_loc4_;
            }
            _loc7_++;
         }
         sendNotification(NoticeConst.CROSSTEAM_BATTLE_FORMATION_UPDATE_SC);
      }
      
      public function ready(param1:int, param2:String, param3:Array, param4:Boolean = false) : void
      {
         var _loc6_:HeroDetailData = null;
         var _loc7_:FormationHeroVO = null;
         var _loc5_:Vector.<HeroDetailData> = new Vector.<HeroDetailData>();
         var _loc8_:int = int(param3.length);
         var _loc9_:int = 0;
         while(_loc9_ < _loc8_)
         {
            _loc6_ = new HeroDetailData(param3[_loc9_],param2);
            _loc7_ = new FormationHeroVO();
            _loc7_.hero = _loc6_;
            this._dataVO.formationHero[String(_loc6_.hid)] = _loc7_;
            _loc5_[_loc9_] = _loc6_;
            _loc9_++;
         }
         this._dataVO.team.members[this._findMemberIndex(param1)].heros = _loc5_;
         if(!param4)
         {
            sendNotification(NoticeConst.CROSSTEAM_BATTLE_READY_UPDATE,[null,Boolean(MainData.getInstance().userData.uid == param1)]);
         }
         else
         {
            sendNotification(NoticeConst.CROSSTEAM_BATTLE_READY_UPDATE,[null,Boolean(MainData.getInstance().userData.uid == param1)]);
         }
      }
      
      public function cancelReady(param1:int) : void
      {
         var _loc2_:int = this._findMemberIndex(param1);
         var _loc3_:Vector.<HeroDetailData> = this._dataVO.team.members[_loc2_].heros;
         var _loc4_:* = int(_loc3_.length - 1);
         while(_loc4_ > -1)
         {
            delete this._dataVO.formationHero[String(_loc3_[_loc4_].hid)];
            _loc4_--;
         }
         this._dataVO.team.members[_loc2_].heros = null;
         sendNotification(NoticeConst.CROSSTEAM_BATTLE_READY_UPDATE,[GL.DEPLOY_CLOSE_TIP_1,Boolean(MainData.getInstance().userData.uid == param1)]);
      }
      
      public function get dataVO() : DataVO
      {
         return this._dataVO;
      }
   }
}

