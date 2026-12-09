package game.modules.activity.view.mc.guildBattle
{
   import game.data.MainData;
   import game.manager.UIManager;
   import game.modules.activity.dataVo.GuildMemberDataVo;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class PlayerAdjustItem extends PlayerListItem
   {
      
      public var endPlayerBtn:Button;
      
      private var _unableEndLabel:Label;
      
      public function PlayerAdjustItem(param1:Boolean = false, param2:Boolean = true)
      {
         super(param1,param2);
         if(param2)
         {
            this.endPlayerBtn = new Button(Globalization.getString("guildChallenge.16"),null,46,UIManager.getMultiUISkin("guildEndPlayBtn"));
            this.endPlayerBtn.x = _list6.x + _list6.width;
            this.endPlayerBtn.y = 3;
            this.addChild(this.endPlayerBtn);
            this.endPlayerBtn.visible = false;
            this._unableEndLabel = new Label(Globalization.getString("guildChallenge.18"),TextFormatLib.grey_12px);
            this._unableEndLabel.x = _list6.x + _list6.width;
            this._unableEndLabel.y = 3;
            this.addChild(this._unableEndLabel);
            this._unableEndLabel.visible = false;
         }
      }
      
      override public function setData(param1:GuildMemberDataVo, param2:Boolean = true) : void
      {
         super.setData(param1);
         if(param1.uid == MainData.getInstance().userData.uid || !param2)
         {
            this.endPlayerBtn.visible = false;
            this._unableEndLabel.visible = true;
         }
         else
         {
            this.endPlayerBtn.visible = true;
            this._unableEndLabel.visible = false;
         }
      }
      
      override public function clearData() : void
      {
         super.clearData();
         this.endPlayerBtn.visible = false;
         this._unableEndLabel.visible = false;
      }
   }
}

