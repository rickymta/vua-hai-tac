package game.data.tavern
{
   import game.data.BindableData;
   import game.data.MainData;
   import game.data.group.HeroData;
   import game.data.group.HeroDetailData;
   import game.manager.XmlManager;
   import game.net.NetConst;
   
   public class TavernData extends BindableData
   {
      
      private var _recruitHerosList:Array;
      
      public var recuritedHero:int;
      
      public function TavernData()
      {
         super();
         this._recruitHerosList = [];
      }
      
      override protected function getRemoteMethod() : String
      {
         return NetConst.CS_HERO_GETPUBHEROES;
      }
      
      override protected function parseProtoData(param1:Object) : void
      {
         var _loc2_:Object = null;
         var _loc3_:HeroDetailData = null;
         this._recruitHerosList = [];
         for each(_loc2_ in param1)
         {
            _loc3_ = new HeroDetailData(_loc2_,null,true);
            this._recruitHerosList.push(_loc3_);
         }
      }
      
      public function addHeroID2RecruitList(param1:int) : void
      {
         this._recruitHerosList.push(new HeroDetailData({"htid":param1},null,true));
      }
      
      public function addHero2RecruitList(param1:HeroData) : void
      {
         this._recruitHerosList.unshift(param1);
      }
      
      public function hasHero(param1:int) : Boolean
      {
         var _loc2_:int = int(this._recruitHerosList.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            if(HeroDetailData(this._recruitHerosList[_loc3_]).htid == param1)
            {
               return true;
            }
            _loc3_++;
         }
         return false;
      }
      
      public function hasAllHero(param1:int) : Boolean
      {
         var xml:XML = null;
         var afterHtid:int = 0;
         var i:int = 0;
         var htid:int = param1;
         var len:int = int(this._recruitHerosList.length);
         xml = XmlManager.soulTransferConfig.children().(@needHeroTid == htid)[0];
         afterHtid = xml == null ? 0 : int(xml.@afterTransferTid);
         i = 0;
         while(i < len)
         {
            if(HeroDetailData(this._recruitHerosList[i]).htid == htid || HeroDetailData(this._recruitHerosList[i]).htid == afterHtid)
            {
               return true;
            }
            i++;
         }
         return false;
      }
      
      public function removeHero(param1:int) : HeroDetailData
      {
         var _loc3_:HeroDetailData = null;
         var _loc4_:HeroDetailData = null;
         var _loc2_:int = 0;
         for each(_loc4_ in this._recruitHerosList)
         {
            if(_loc4_.htid == param1)
            {
               _loc3_ = _loc4_;
               this._recruitHerosList.splice(_loc2_,1);
               break;
            }
            _loc2_++;
         }
         return _loc3_;
      }
      
      public function getHeroInfoByHtid(param1:int) : HeroDetailData
      {
         var aimHero:HeroDetailData = null;
         var xml:XML = null;
         var afterHtid:int = 0;
         var groupHero:Array = null;
         var hero:HeroDetailData = null;
         var htid:int = param1;
         var i:int = 0;
         xml = XmlManager.soulTransferConfig.children().(@needHeroTid == htid)[0];
         afterHtid = xml == null ? 0 : int(xml.@afterTransferTid);
         groupHero = MainData.getInstance().groupData.list;
         for each(hero in this._recruitHerosList)
         {
            if(hero.hid == htid || hero.hid == afterHtid)
            {
               aimHero = hero;
               break;
            }
            i++;
         }
         return aimHero;
      }
      
      public function getHeroInfo(param1:int) : HeroDetailData
      {
         var i:int = 0;
         var aimHero:HeroDetailData = null;
         var xml:XML = null;
         var afterHtid:int = 0;
         var groupHero:Array = null;
         var hero:HeroDetailData = null;
         var htid:int = param1;
         i = 0;
         xml = XmlManager.soulTransferConfig.children().(@needHeroTid == htid)[0];
         afterHtid = xml == null ? 0 : int(xml.@afterTransferTid);
         groupHero = MainData.getInstance().groupData.list;
         for each(hero in this._recruitHerosList)
         {
            if(hero.htid == htid || hero.htid == afterHtid)
            {
               aimHero = hero;
               break;
            }
            i++;
         }
         if(!aimHero)
         {
            i = 0;
            while(i < groupHero.length)
            {
               if(HeroDetailData(groupHero[i]).htid == htid || HeroDetailData(groupHero[i]).htid == afterHtid)
               {
                  aimHero = groupHero[i];
                  break;
               }
               i++;
            }
         }
         return aimHero;
      }
      
      public function get recruitHerosList() : Array
      {
         return this._recruitHerosList;
      }
      
      override public function getOpenSwitchEnums() : Array
      {
         return [3];
      }
   }
}

