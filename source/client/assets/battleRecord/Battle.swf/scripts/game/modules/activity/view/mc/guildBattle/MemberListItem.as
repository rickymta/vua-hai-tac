package game.modules.activity.view.mc.guildBattle
{
   import flash.display.Sprite;
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import game.modules.activity.dataVo.GuildMemberDataVo;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   import util.createLabel;
   
   public class MemberListItem extends Sprite
   {
      
      private var _list1:Label;
      
      private var _list2:Label;
      
      private var _list3:Label;
      
      public var startPlayerBtn:Button;
      
      private var _uid:int;
      
      public function MemberListItem(param1:Boolean = true)
      {
         var _loc2_:UISkin = null;
         var _loc3_:UISkin = null;
         var _loc4_:UISkin = null;
         super();
         if(param1)
         {
            _loc2_ = UIManager.getUISkin("splite_small_hor");
            _loc2_.x = 4;
            _loc2_.y = 25;
            _loc2_.width = 228;
            this.addChild(_loc2_);
            this._list1 = createLabel("",1,4,40,this,"center",TextFormatLib.format_0xFFB932_12px_center,null,false,true);
            this._list2 = createLabel("",40,4,90,this,"center",TextFormatLib.format_0xFFB932_12px_center,null,false,true);
            this._list3 = createLabel("",132,4,70,this,"center",TextFormatLib.format_0x00FF00_12px,null,false,true);
            this._list3.mouseEnabled = false;
            this.startPlayerBtn = new Button(Globalization.getString("guildChallenge.19"),null,46,UIManager.getMultiUISkin("guildJoinPlayBtn"));
            this.startPlayerBtn.x = 178;
            this.startPlayerBtn.y = 4;
            this.addChild(this.startPlayerBtn);
            this.startPlayerBtn.visible = false;
         }
         else
         {
            this._list1 = createLabel(Globalization.getString("Globalization.191"),1,6,40,this,"center",TextFormatLib.format_0xEBCE82_12px_center,null,false,true);
            _loc3_ = UIManager.getUISkin("split_vertical_short");
            _loc3_.x = 40;
            _loc3_.y = 4;
            this.addChild(_loc3_);
            this._list2 = createLabel(Globalization.getString("battle.43"),40,6,90,this,"center",TextFormatLib.format_0xEBCE82_12px_center,null,false,true);
            _loc4_ = UIManager.getUISkin("split_vertical_short");
            _loc4_.x = 130;
            _loc4_.y = 4;
            this.addChild(_loc4_);
            this._list3 = createLabel(Globalization.getString("WorldRes.9"),130,6,70,this,"center",TextFormatLib.format_0xEBCE82_12px_center,null,false,true);
         }
         this.addChild(this._list1);
         this.addChild(this._list2);
         this.addChild(this._list3);
      }
      
      public function setData(param1:GuildMemberDataVo) : void
      {
         this._uid = param1.uid;
         this._list1.text = String(param1.userLevel);
         this._list2.text = param1.uname;
         this._list3.defaultTextFormat = param1.isPlayer ? TextFormatLib.format_0x00FF00_12px : TextFormatLib.format_verdana_0xff0000_12px;
         this._list3.text = param1.isPlayer ? Globalization.getString("guildChallenge.21") : Globalization.getString("guildChallenge.20");
         this.startPlayerBtn.visible = !param1.isPlayer;
      }
      
      public function updateStatus(param1:Boolean) : void
      {
         this._list3.defaultTextFormat = param1 ? TextFormatLib.format_0x00FF00_12px : TextFormatLib.format_verdana_0xff0000_12px;
         this._list3.text = param1 ? Globalization.getString("guildChallenge.21") : Globalization.getString("guildChallenge.20");
         this.startPlayerBtn.visible = !param1;
      }
      
      public function clearData() : void
      {
         this._list1.text = "";
         this._list2.text = "";
         this._list3.text = "";
         this.startPlayerBtn.visible = false;
      }
      
      public function getSpaceByIndex(param1:int) : Number
      {
         switch(param1)
         {
            case 0:
               return 40 - 1;
            case 1:
               return 130 - 1;
            default:
               return 40 - 1;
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

