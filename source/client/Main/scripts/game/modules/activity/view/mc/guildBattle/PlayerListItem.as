package game.modules.activity.view.mc.guildBattle
{
   import flash.display.Sprite;
   import game.manager.UIManager;
   import game.modules.activity.dataVo.GuildMemberDataVo;
   import game.modules.activity.utils.ActivityUtils;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   import util.createLabel;
   
   public class PlayerListItem extends Sprite
   {
      
      private var _uid:int;
      
      protected var _list1:Label;
      
      protected var _list2:Label;
      
      protected var _list3:Label;
      
      protected var _list4:Label;
      
      protected var _list5:Label;
      
      protected var _list6:Label;
      
      public function PlayerListItem(param1:Boolean = false, param2:Boolean = true)
      {
         var _loc3_:UISkin = null;
         var _loc4_:UISkin = null;
         var _loc5_:UISkin = null;
         var _loc6_:UISkin = null;
         var _loc7_:UISkin = null;
         var _loc8_:UISkin = null;
         super();
         if(!param1)
         {
            _loc3_ = UIManager.getUISkin("splite_small_hor");
            _loc3_.x = 4;
            _loc3_.y = 25;
            this._list1 = createLabel("",1,4,60,this,"center",TextFormatLib.format_0xFFB932_12px_center,null,false,true);
            this._list2 = createLabel("",60,4,86,this,"center",TextFormatLib.format_0xFFB932_12px_center,null,false,true);
            this._list3 = createLabel("",146,4,60,this,"center",TextFormatLib.format_0xFFB932_12px_center,null,false,true);
            this._list4 = createLabel("",206,4,40,this,"center",TextFormatLib.format_0xFFB932_12px_center,null,false,true);
            this._list5 = createLabel("",246,4,80,this,"center",TextFormatLib.format_0xFFB932_12px_center,null,false,true);
            if(param2)
            {
               this._list6 = createLabel("",326,4,90,this,"center",TextFormatLib.format_0xFFB932_12px_center,null,false,true);
               _loc3_.width = 472;
            }
            else
            {
               this._list6 = createLabel("",326,4,126,this,"center",TextFormatLib.format_0xFFB932_12px_center,null,false,true);
               _loc3_.width = 466;
            }
            this.addChild(_loc3_);
         }
         else
         {
            this._list1 = createLabel(Globalization.getString("guildChallenge.9"),1,6,60,this,"center",TextFormatLib.format_0xEBCE82_12px_center,null,false,true);
            _loc4_ = UIManager.getUISkin("split_vertical_short");
            _loc4_.x = 60;
            _loc4_.y = 4;
            this.addChild(_loc4_);
            this._list2 = createLabel(Globalization.getString("battle.43"),60,6,86,this,"center",TextFormatLib.format_0xEBCE82_12px_center,null,false,true);
            _loc5_ = UIManager.getUISkin("split_vertical_short");
            _loc5_.x = 146;
            _loc5_.y = 4;
            this.addChild(_loc5_);
            this._list3 = createLabel(Globalization.getString("user.74"),146,6,60,this,"center",TextFormatLib.format_0xEBCE82_12px_center,null,false,true);
            _loc6_ = UIManager.getUISkin("split_vertical_short");
            _loc6_.x = 206;
            _loc6_.y = 4;
            this.addChild(_loc6_);
            this._list4 = createLabel(Globalization.getString("guildChallenge.10"),206,6,40,this,"center",TextFormatLib.format_0xEBCE82_12px_center,null,false,true);
            _loc7_ = UIManager.getUISkin("split_vertical_short");
            _loc7_.x = 246;
            _loc7_.y = 4;
            this.addChild(_loc7_);
            this._list5 = createLabel(Globalization.getString("Globalization.gongxianzhi"),246,6,80,this,"center",TextFormatLib.format_0xEBCE82_12px_center,null,false,true);
            _loc8_ = UIManager.getUISkin("split_vertical_short");
            _loc8_.x = 326;
            _loc8_.y = 4;
            this.addChild(_loc8_);
            if(param2)
            {
               this._list6 = createLabel(Globalization.getString("WorldRes.9"),326,4,90,this,"center",TextFormatLib.format_0xEBCE82_12px_center,null,false,true);
            }
            else
            {
               this._list6 = createLabel(Globalization.getString("WorldRes.9"),326,4,126,this,"center",TextFormatLib.format_0xEBCE82_12px_center,null,false,true);
            }
         }
         this.addChild(this._list1);
         this.addChild(this._list2);
         this.addChild(this._list3);
         this.addChild(this._list4);
         this.addChild(this._list5);
         this.addChild(this._list6);
      }
      
      public function setData(param1:GuildMemberDataVo, param2:Boolean = true) : void
      {
         this._uid = param1.uid;
         this._list1.text = String(param1.order);
         this._list2.text = param1.uname;
         this._list3.text = String(param1.fightNumber);
         this._list4.text = String(param1.userLevel);
         this._list5.text = String(param1.contribute);
         this._list6.text = ActivityUtils.getOffLineTextByDays(param1.curStatus,param1.lastLoginTime);
      }
      
      public function clearData() : void
      {
         this._list1.text = "";
         this._list2.text = "";
         this._list3.text = "";
         this._list4.text = "";
         this._list5.text = "";
         this._list6.text = "";
      }
      
      public function getSpaceByIndex(param1:int) : Number
      {
         switch(param1)
         {
            case 0:
               return 60 - 1;
            case 1:
               return 146 - 1;
            case 2:
               return 206 - 1;
            case 3:
               return 246 - 1;
            case 4:
               return 326 - 1;
            default:
               return 60 - 1;
         }
      }
      
      public function get uid() : int
      {
         return this._uid;
      }
      
      public function set uid(param1:int) : void
      {
         this._uid = param1;
      }
   }
}

