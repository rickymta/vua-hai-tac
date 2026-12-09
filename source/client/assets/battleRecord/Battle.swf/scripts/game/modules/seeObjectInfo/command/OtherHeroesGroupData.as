package game.modules.seeObjectInfo.command
{
   import game.data.group.HeroData;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.items.framework.items.PartnerDress;
   
   public class OtherHeroesGroupData
   {
      
      public var uname:String;
      
      public var masterHtid:int;
      
      public var hasDress:Boolean;
      
      public var dressList:Array;
      
      private var _list:Array;
      
      public function OtherHeroesGroupData()
      {
         super();
         this._list = [];
         this.dressList = [];
      }
      
      public function setData(param1:Object, param2:String, param3:int, param4:int, param5:int, param6:int, param7:int, param8:Object = null, param9:Boolean = false) : void
      {
         var _loc10_:String = null;
         var _loc11_:OtherHeroData = null;
         var _loc12_:game.items.framework.items.Item = null;
         for(_loc10_ in param1)
         {
            _loc11_ = new OtherHeroData(param1[_loc10_],param2,param4,false);
            if(_loc11_.htid == param3)
            {
               _loc11_.talent_st_id = param5;
               _loc11_.imageDress = param6;
               _loc11_.roleManlyLv = param7;
               this.hasDress = _loc11_.hasDress;
               this.dressList = _loc11_.dressList;
            }
            if(param8)
            {
               if(param9)
               {
                  if(_loc11_.tianfu)
                  {
                     _loc11_.tianfu.setGiftProperty(param8[param1[_loc10_].hid].talnentinfo,int(param8.cur_formation),int(param8.cur_formation_lv));
                  }
                  _loc11_.goodWil_exp = param8[param1[_loc10_].hid].goolwill.exp;
                  _loc11_.goodWil_lv = param8[param1[_loc10_].hid].goolwill.level;
                  _loc11_.transfer_num = param8[param1[_loc10_].hid].reburthnum;
                  _loc11_.rebirthNum = param8[param1[_loc10_].hid].reburthnum;
               }
               else
               {
                  if(_loc11_.tianfu)
                  {
                     _loc11_.tianfu.setGiftProperty(param8.talnentinfo,int(param8.cur_formation),int(param8.cur_formation_lv));
                  }
                  _loc11_.goodWil_exp = param8.goolwill.exp;
                  _loc11_.goodWil_lv = param8.goolwill.level;
                  _loc11_.transfer_num = param8.reburthnum;
                  _loc11_.rebirthNum = param8.reburthnum;
               }
               if(param1[_loc10_].rageSkill != 0)
               {
                  _loc11_.skillInfo.nomalSkill.id = param1[_loc10_].attackSkill;
                  _loc11_.skillInfo.killSkill.id = param1[_loc10_].rageSkill;
               }
               if(param1[_loc10_].va_hero.dress[1].hasOwnProperty("item_template_id"))
               {
                  _loc11_.imageDress = param6;
               }
            }
            if(Boolean(param1[_loc10_].va_hero.partnerdress) && Boolean(param1[_loc10_].va_hero.partnerdress[1].hasOwnProperty("item_template_id")))
            {
               _loc12_ = ItemFactory.creatItem(param1[_loc10_].va_hero.partnerdress[1],true);
               _loc11_.partnerDress = _loc12_ as PartnerDress;
            }
            this.addHero(_loc11_);
         }
         this.uname = param2;
         this.masterHtid = param3;
      }
      
      public function addHero(param1:HeroData) : void
      {
         this._list.push(param1);
      }
      
      public function get list() : Array
      {
         return this._list.slice();
      }
      
      public function getHeroDataByHeroID(param1:int) : OtherHeroData
      {
         var _loc2_:int = 0;
         while(_loc2_ < this._list.length)
         {
            if(this._list[_loc2_].hid == param1)
            {
               break;
            }
            _loc2_++;
         }
         this._list[_loc2_].parseData();
         return this._list[_loc2_];
      }
   }
}

